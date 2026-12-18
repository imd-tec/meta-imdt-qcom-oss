# LAVA Hardware Tests

These tests run automatically on real hardware (IMDT 8550 SBC) via [LAVA](https://lava.readthedocs.io/) on every commit to `master` and on every pull request.

Each built image (`qcom-minimal-image` and `qcom-multimedia-image`) is deployed
and tested on **both boards** as separate CI runs:

| Board tag | Board | Harness host | Camera |
|-----------|-------|--------------|--------|
| `8550-8gb-1` | 8 GB IMDT 8550 SBC | pi-tester-3, port 22 (`DUT_SSH_HOST_8GB_1` secret) | yes |
| `8550-8gb-2` | 8 GB IMDT 8550 SBC | pi-tester-9, port 22 (`DUT_SSH_HOST_8GB_2` secret) | no |

Neither board has a network of its own — each is attached over USB to its
harness host (a normal Debian machine on the lab LAN) and reached only via
`adb`. The ssh endpoint above is the *harness host's* own sshd, not the
board's: the `lava-dut` key's `authorized_keys` entry on that host forces
every session through [`lava/adb-shell-relay.sh`](../lava/adb-shell-relay.sh),
which transparently relays both one-shot commands and LAVA's persistent
interactive test shell into `adb shell` on the attached board. See that
script's own header for exactly how each case (plain exec, the `sftp-server`
subsystem `scp` defaults to, and the `root@`-prompted interactive shell) is
handled.

The two boards' pipelines run in parallel (one CI job per image × board
combination); runs against the *same* board serialise. The per-board
parameters (device tag, harness host, memory threshold, camera presence) are
defined in the `setup` job of `build-imdt-base-image.yml` and applied to the
generic job definitions in `lava/` by the "Prepare board-specific LAVA job
definitions" step of `lava-tests.yml`.

Within a run the LAVA jobs execute sequentially: the OSTree deploy must
succeed (and boots the board into the deployment under test) before the
SSH/camera jobs run against the freshly-deployed rootfs.

## Staging and board locking

The private (`meta-imdt-qcom-oss-dev`) and public (`meta-imdt-qcom-oss`) repos
run this workflow against the same LAVA server and boards, often for the same
commit.

- Each repo stages into its own directory, `<LAVA_IMAGES_DIR>/<repo>/`, created
  by the `prune-lava-images` job, so one repo never overwrites the other's
  archives, FIT or camera frames. Branch builds stage only the minimal image they
  built; tag builds stage every image.
- Staged files older than three days are deleted before each build, and a run
  whose LAVA jobs all pass deletes its own.
- The concurrency group serialises a repo's jobs per board, but not the two
  repos against each other. So each `lava-test` job also takes a per-board lock
  on the LAVA server before it deploys, and releases it once its LAVA jobs
  finish, even on failure. A job waits up to 150 minutes for the lock. A lock
  older than four hours is treated as left by a dead job and broken. To see who
  holds a board, read `<lock root>/<board-tag>/owner` on the LAVA server.

The lock uses its own ssh key, the `LAVA_LOCK_SSH_KEY` secret in both repos. On
the LAVA server, the key's `authorized_keys` entry makes `lava/board-lock.sh` its
forced command, so the key can only take or release a board lock:

```
command="<path>/lava/board-lock.sh <LAVA_IMAGES_DIR>/.locks",restrict ssh-ed25519 AAAA... ci-board-lock
```

Install `lava/board-lock.sh` at `<path>` on the LAVA server and keep it in step
with the repo. The workflow only sends `acquire|release <board-tag> <owner>`, and
the script rejects anything else.

## Job 1 — OSTree Deploy (`ostree-deploy`)

Pushes the build's OSTree commit archive (`*.ostreecommit.tar.xz`) to the DUT
over ssh/scp in resumable 64 MB chunks, unpacks it, exposes it as a throwaway
`file://` OSTree remote and then runs the on-target `ostree-imdt-update` helper
to pull and stage it — the same script a fielded board runs, so CI covers the
real update path rather than open-coded `ostree` calls. The board's production
`imdt` remote is left untouched, and the CI-only remote is removed at the end.
Each staging copy is freed as soon as it is consumed, so the ~6 GB rootfs only
ever grows by the delta of the new commit. After the reboot the job checks the
running deployment changed and that `imdt-ostree-bless` cleared the systemd-boot
BLS boot counter — without that the next reboot would roll back, since the board
has no EFI variables.

| Test Case | Description |
|-----------|-------------|
| `ssh-detect` | DUT is reachable over ssh |
| `commit-present` | commit archive is staged in `/images/<repo>` on the LAVA worker |
| `push-commit` | archive is pushed to the device and its md5 matches |
| `unpack-commit` | archive unpacks into a local ostree repo on the DUT |
| `update-remote` | unpacked repo is registered as the throwaway `lava-local` remote |
| `ostree-deploy` | `ostree-imdt-update` pulls the commit and stages it as a new deployment |
| `root-unlocked` | ostree's immutable bit is cleared from the deployment roots, so `ssh-tests` can scp its overlay into `/lava-<id>` |
| `dtb-fit-updated` | This build's FIT (base DTB and overlays) is installed on the `dtb` partition, so DT changes reach the board. It must arrive intact and parse first, and the old FIT is restored on failure (skipped if CI staged no FIT) |
| `dtb-overlays-default` | The DT overlay list in the `dtb` partition's FIT is reset before the reboot to the display overlay, the board's camera overlays (`CAMERA_PORTS`) and, on Rev 5, CYPD6125, since hand-enabled overlays otherwise survive every deploy (skipped if the DUT has no `qcom-metadata-editor`) |
| `reboot` | Device reboots and comes back with a **new** `boot_id` (a genuine reboot, immune to transient ssh drops) |
| `deployment-switched` | Running deployment checksum differs from the pre-update one |
| `boot-blessed` | No `+tries` BLS entry remains, i.e. the boot counter was blessed and the deployment will not roll back |
| `post-boot-shell` | Post-update shell is accessible; `/etc/hwrevision` readable |

## Job 2 — System Tests (`ssh-tests`)

Runs over SSH on the updated rootfs. Groups of tests are submitted as independent LAVA test definitions.

### `system-info` — Basic system information

| Test Case | Description |
|-----------|-------------|
| `kernel-version` | `uname -a` succeeds and prints kernel version |
| `hwrevision` | `/etc/hwrevision` is present and readable |
| `rootfs-slot` | Active rootfs slot is present in kernel command line |

### `resources` — Disk and memory

| Test Case | Description |
|-----------|-------------|
| `disk-free` | `df -h /` succeeds (rootfs is mounted and readable) |
| `mem-free` | `free -m` succeeds (memory stats available) |
| `mem-avail-min` | Available memory (`free -m` available column) meets the per-board minimum: ≥4500 MB on both 8 GB boards (`MEM_MIN_MB` parameter) |

### `wifi` — Wireless interface

Reports a `skip` on boards where Wi-Fi is not expected to work
(`has-wifi: false` in `build-imdt-base-image.yml` → `WIFI_PRESENT`
parameter). Currently skipped on the 8 GB board: the IW416 enumerates on
SDIO but no driver binds with the current image.

| Test Case | Description |
|-----------|-------------|
| `wifi-present` | `mlan0` (NXP IW416) interface is present in `ip link` |

### `ar1335-stream` — Camera streaming

Each board lists the CSI ports that have an AR1335 fitted (`camera-ports` for
the board in `build-imdt-base-image.yml`, which flows into the `CAMERA_PORTS`
parameter). `ostree-deploy` applies the overlay for each of those ports and no
others, and this suite checks and streams every one of them. On a board with no
ports listed, the suite reports `skip`.

| Board | Cameras |
|---|---|
| `8550-8gb-1` (pi-tester-3) | None. CSI0 and CSI4 hold AR2020s, which are not tested yet |
| `8550-8gb-2` (pi-tester-9) | CSI2, CSI3, CSI5, CSI7 |

| Test Case | Description |
|-----------|-------------|
| `pipeline-setup` | `/usr/sbin/qcs8550-ar1335.sh` exits 0 |
| `sensor-enumerated` | `media-ctl -d /dev/media0 -p` shows one `ar1335` entity per listed port |
| `csiN-stream-30-frames` | For each listed port N, `v4l2-ctl --stream-mmap --stream-count=30` on the video device the script reported for CSI N completes within 60 s |
| `stream-all-together` | Every camera streams 30 frames at the same time. Skipped with fewer than two cameras |

### `sdcard` — SD card

Reports a `skip` on fixtures without an SD card inserted (`has-sdcard: false`
for the board in `build-imdt-base-image.yml` → `SDCARD_PRESENT` parameter).
Currently skipped on the 8 GB fixture (no card fitted).

| Test Case | Description |
|-----------|-------------|
| `sdcard-present` | `/dev/mmcblk0` is present |

### `pcie-gbe` — PCIe routing and Gigabit Ethernet (LAN7430)

| Test Case | Description |
|-----------|-------------|
| `pcie0-root-complex` | PCIe0 root complex (`0000:00:00.0`) appears in `lspci` — feeds the M.2 Key-E slot |
| `pcie1-root-complex` | PCIe1 root complex (`0001:00:00.0`) appears in `lspci` — feeds the on-board switch |
| `lan7430-present` | Microchip LAN7430 (`1055:7430`) appears in `lspci` — confirms PCIe switch is in default GbE routing |
| `lan743x-driver-bound` | `lan743x` driver has at least one bound PCI device |

### `hardware` — Hardware subsystems

| Test Case | Description |
|-----------|-------------|
| `gpu-drm-render` | `/dev/dri/renderD128` exists (GPU render node) |
| `gpu-drm-card` | `/dev/dri/card0` exists (GPU card node) |
| `bluetooth-present` | `/sys/class/bluetooth/hci0` exists |
| `rtc-present` | `/dev/rtc0` exists |
| `cpu-freq-scaling` | `scaling_governor` sysfs entry present for CPU0 |
| `i2c-buses` | At least one `/dev/i2c-*` device node present |
| `iommu-groups` | At least one IOMMU group present under `/sys/kernel/iommu_groups/` |
| `hwrng-readable` | `/dev/hwrng` yields at least 16 bytes |

### `adsp` — ADSP bring-up and audio PD

| Test Case | Description |
|-----------|-------------|
| `adsp-running` | The ADSP remoteproc state is `running` |
| `adsp-booted` | The kernel log shows `remote processor adsp is now up` |
| `adsp-no-crash` | No `crash detected in adsp` recovery cycle since boot |
| `fastrpc-adsp-node` | `/dev/fastrpc-adsp` exists |
| `fastrpc-remote-heap` | The fastrpc node was given the `adsp-rpc-remote-heap` region, which static PD creation needs |
| `audiopd-active` | `adsprpcd_audiopd.service` is active |

### `adsp-sensors` — SSC sensors through the ADSP

`qcom-sensors-binaries` is LICENSE.qcom, so it is not in the open-source
multimedia image. Every case is skipped on an image without it.

| Test Case | Description |
|-----------|-------------|
| `sscrpcd-active` | `sscrpcd.service`, which serves the ADSP sensors registry files, is active |
| `sensor-service` | The Sensor Core QMI service (400) appears within `SNS_WAIT` seconds |
| `sensor-accel`, `sensor-gyro` | The LSM6DSV IMU streams via `see_workhorse` |
| `sensor-mag` | The AK09918C magnetometer streams |
| `sensor-ambient_temperature`, `sensor-humidity` | The SHT40 reports |
| `adsp-no-crash-after-sensors` | Streaming caused no ADSP crash |

### `dsp-htp` — cDSP HTP (NPU) sustained inference

Runs a real MobileNetV2 model on the cDSP's Hexagon Tensor Processor via
onnxruntime-qnn (`cdsp-htp-test`, see `recipes-test/cdsp-htp-test`) repeatedly
for `HTP_DURATION_S` seconds (default 30), so a session that wedges shortly
after a successful first inference doesn't pass undetected. Reports a skip if
the image doesn't have `cdsp-htp-test` installed (qcs8550 minimal and proprietary images only).

| Test Case | Description |
|-----------|-------------|
| `htp-sustained-inference` | Repeated MobileNetV2 inference on the HTP succeeds for the full duration |

Parameters: `HTP_DURATION_S` (default `30`, seconds to keep running inference for).

### `remote-desktop` — Remote desktop (VNC)

Checks that the remote desktop service serves VNC, that a client can complete
the opening exchange of a VNC login, and that stopping and starting it works
without affecting `weston.service`. The connection check is a minimal stand-in
for a VNC client: it reads the server's greeting, sends one back, and reads how
many login methods are offered. `weston.service` is never restarted.

Skipped in full on images without the service, i.e. `qcom-minimal-image`.

| Test Case | Description |
|-----------|-------------|
| `remote-desktop-enabled` | Service is enabled, so a board with no display is reachable without enabling it first |
| `remote-desktop-active` | Service is running |
| `serves-vnc` | A VNC server answers on port 5900 within `VNC_WAIT` seconds and offers at least one login method |
| `survives-client` | Service is still running after a client has connected |
| `gpu-in-use` | The service's compositor has `/dev/dri/renderD128` open, so it is drawn by the GPU and not in software |
| `weston-active` | `weston.service` is running before the remote desktop is stopped |
| `vnc-absent-when-stopped` | Nothing answers on the port once the service is stopped |
| `weston-unaffected-by-stop` | `weston.service` is in the same state after the remote desktop is stopped |
| `vnc-returns-when-started` | The VNC server answers again once the service is started |

Parameters: `VNC_PORT` (default `5900`) and `VNC_WAIT` (default `15`, seconds
allowed for the service to start before the VNC server answers).

## Job 3 — AR1335 Frame Capture (`ar1335-capture`)

Captures a raw frame from the AR1335 camera over ssh and de-mosaics it to a PNG, which is uploaded as a CI artifact. This job only runs on boards with a camera listed (currently both), and captures from the camera on the lowest CSI port. The output PNG is board-specific (`/images/<repo>/ar1335_<board-tag>.png`) so parallel board runs don't overwrite each other's frame.

| Test Case | Description |
|-----------|-------------|
| `pipeline-setup` | Camera pipeline script exits 0 (run via ssh) |
| `capture-raw-frame` | `v4l2-ctl --stream-to` captures one raw frame to `/tmp/ar1335_frame.raw` |
| `demosaic` | `demosaic.py` converts the raw frame to `/images/<repo>/ar1335_<board-tag>.png` |

## PCIe M.2 Key-B — not covered by CI

There is no Key-B job any more. Routing PCIe1 to the M.2 Key-B slot (J46)
instead of the LAN7430 needs the `qcs8550-imdt-sbc-pcie-keyb` overlay, and
overlays are applied by the **UEFI firmware** from the FIT image at boot (see
[Device Tree Overlays](../README.md#device-tree-overlays)) — the old U-Boot
`fw_setenv overlays` runtime switch does not exist on a systemd-boot board, so a
LAVA job cannot flip the routing between test runs.

The images CI builds therefore always take the GbE path, which `ssh-tests`
asserts in [`pcie-gbe`](#pcie-gbe--pcie-routing-and-gigabit-ethernet-lan7430).
Key-B is verified by hand against an image built with the overlay added to
`FIT_DTB_COMPATIBLE`; the checks that job used to make were `no-lan7430` and
`no-lan743x-driver` (the LAN7430 disappears from `lspci` once PCIe1 is routed
away from it) plus any device appearing on `0001:01:00.0`.
