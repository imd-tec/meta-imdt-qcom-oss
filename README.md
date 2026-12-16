<img src="docs/logo.png" alt="IMD Technologies" width="200"/>

# meta-imdt-qcom-oss - Getting Started Guide 

[![Build Status](https://github.com/imd-tec/meta-imdt-qcom-oss/actions/workflows/build-imdt-base-image.yml/badge.svg)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-minimal-image 8550-8gb-1 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-minimal-image-8550-8gb-1.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-minimal-image 8550-8gb-2 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-minimal-image-8550-8gb-2.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-multimedia-image 8550-8gb-1 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-multimedia-image-8550-8gb-1.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-multimedia-image 8550-8gb-2 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-multimedia-image-8550-8gb-2.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-multimedia-proprietary-image 8550-8gb-1 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-multimedia-proprietary-image-8550-8gb-1.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)
[![qcom-multimedia-proprietary-image 8550-8gb-2 QA Tests](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/WilliamBright-IMD/1a72a27d66a7fdf5017e0f435d8f283d/raw/hardware-tests-qcom-multimedia-proprietary-image-8550-8gb-2.json&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0NCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjM2VjNmEwIiBzdHJva2Utd2lkdGg9IjUiLz48dGV4dCB4PSI1MCIgeT0iNjEiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiBmb250LXNpemU9IjI4IiBmb250LXdlaWdodD0iYm9sZCIgZmlsbD0id2hpdGUiIHRleHQtYW5jaG9yPSJtaWRkbGUiPmltZHQ8L3RleHQ+PC9zdmc+)](../../actions/workflows/build-imdt-base-image.yml)

![IMDT 8550 SBC](docs/imdt-8550-sbc.png)

The role of this meta layer is the following:
  - Provide an open source friendly BSP for IMDT Qualcomm boards
  - No qualcomm login needed
  - Track master branch Yocto/OpenEmbedded and [meta-qcom](https://github.com/qualcomm-linux/meta-qcom)
  - Track upstream Linux
  - Easy-to-use kas based build process 

The images are built on top of the [meta-qcom-distro](https://github.com/qualcomm-linux/meta-qcom-distro) distribution.

## Table of Contents

- [Feature Support](#feature-support)
- [Upstreaming Status](#upstreaming-status)
- [Boot Chain](#boot-chain)
- [Device Tree Overlays](#device-tree-overlays)
- [UFS Layout](#ufs-layout)
- [References](#references)
- [Downloading prebuilt release images](#downloading-prebuilt-release-images)
- [Prerequisites](#prerequisites)
- [Building release images](#building-release-images)
- [Deploying images](#deploying-images)
- [Working with the board](#working-with-the-board)
- [OS Updates](#os-updates)
- [Appendix](#appendix)

## Feature Support
> [!NOTE]
> CDSP FastRPC works on the QCS8550 SBC: unsigned-PD module loading and
> real NPU inference (via onnxruntime-qnn's HTP backend) both run
> reliably, covered by the `dsp-htp` LAVA suite (see
> [docs/lava-tests.md](docs/lava-tests.md)). On the Rev 5 board the ADSP
> runs the audio PD and the SSC sensor hub, which reads the IMU,
> magnetometer and temperature/humidity sensor (see
> [ADSP Sensors and Audio](#adsp-sensors-and-audio)), covered by the `adsp`
> and `adsp-sensors` LAVA suites.
>
> Bluetooth is not supported at the moment due to an issue with RTS/CTS
> lines.
>
> The QCS6490 SBC (4GB) column reflects early bring-up: the board boots to a
> login prompt from eMMC, and most of its peripherals are only confirmed to
> probe rather than being runtime-tested. That board boots from the on-SoM
> eMMC of the IM-SOM-6490. The IM-SOM-6491, the same SoM with 128 GB UFS 3.1
> instead of eMMC, is in bring-up: releases carry a UFS flash tarball for it
> (see [Flashing the QCS6490 SBC](#flashing-the-qcs6490-sbc)).
> The Hardware / Interface / Kernel Driver columns describe the QCS8550 SBC.
>
> The Ubuntu column is the [Ubuntu image](#ubuntu-images) on a QCS8550 SBC
> Rev 5. It uses the same kernel and firmware as the Yocto images, so ❔ means
> not yet tried on Ubuntu rather than expected to fail. The Ubuntu image on the
> QCS6490 SBC has not been booted yet.

| Feature | Hardware | Interface | Kernel Driver | QCS8550 SBC Rev 2 (12GB) Status | QCS8550 SBC Rev 5 (8GB) Status | QCS6490 SBC (4GB) Status | Ubuntu 26.04 on QCS8550 SBC Rev 5 |
|---|---|---|---|---|---|---|---|
| ADSP | Hexagon v73 DSP | — | remoteproc, fastrpc | 🚧 | ✅ Audio PD and SSC sensors | ✅ | 🚧 Running, `adsprpcd` and the audio PD up; FastRPC sessions on the ADSP fail, no SSC sensors |
| Android Debug Bridge (ADB) | — | USB | — | ✅ | ✅ | ✅ | ✅ |
| Audio (LPASS) | TI TLV320AIC3101 | Primary MI2S via the ADSP (AudioReach) | q6apm, tlv320aic3x | 🚧 Planned | 🚧 Card registers, audible output untested | ❌ | ❌ No sound card with the LT9611UXD overlay (its DP0 link has no codec) |
| Bluetooth | NXP IW416 | UART14 | btnxpuart | ❌ | ❌ | ❌ | ❌ |
| Camera (AR1335 - 13MP) | ON Semiconductor AR1335 | CSI0 to CSI7 | ar1335 | ✅ CSI0 | ✅ CSI0; CSI2, CSI3, CSI5 and CSI7 streaming together | ✅ | ✅ Raw 4208x3120 capture |
| CDSP | Hexagon DSP | — | remoteproc | ✅ | ✅ | ✅ | ✅ FastRPC (`fastrpc_test`) |
| Debug Serial Console (J19)| — | UART7 (115200 baud) | qcom-geni-serial | ✅ | ✅ | ✅ | ✅ |
| DDR Memory | 8GB / 12GB LPDDR5 | — | — | ✅ 12GB | ✅ 8GB | ✅ 4GB | ✅ 8GB |
| DisplayPort over USB Type-C | Cypress CYPD6125 | DWC3 (QCOM) / USB-C DP Alt Mode | ucsi_ccg | ❌ | ✅ | ✅ | ❔ Untested |
| Gigabit Ethernet | Microchip LAN7430 | PCIe1 (default) | lan743x | ✅ | ✅ | ✅ | ✅ 1 Gb/s |
| PCIe Expansion (M.2 Key-B) | PCIe switch downstream Key-B port | PCIe1 (overlay) | qcom-pcie | ✅ Requires Key-B DTBO overlay | ✅ Requires Key-B DTBO overlay | 🚧 | ❔ Untested |
| GPIO | PM8550 GPIO bank | SPMI | qcom-spmi-gpio | ✅ | ✅ | ✅ | ✅ `gpiod` |
| GPU (Adreno) | Adreno | — | msm drm | ✅ | ✅ | ❌ | ✅ glmark2 at 4K |
| HDMI Display (up to 4K60) | Lontium LT9611UXD (IM-PCA-0055-01) | DSI0 + DSI1 (dual DSI) | lt9611c | ❌ | ✅ Requires LT9611UXD DTBO overlay | ✅ Up to 4K30 (DSI0 only), requires LT9611UXD DTBO overlay | ✅ GNOME desktop, requires LT9611UXD DTBO overlay |
| I2C | QupV3 I2C hub | I2C | geni-i2c | ✅ | ✅ | ✅ | ✅ `i2cdetect` |
| IPA | Qualcomm IP Accelerator | — | ipa | ✅ | ✅ | ❌ | 🚧 Probes |
| ISP (CAMX) | Qualcomm proprietary camera framework | — | — | ❌ | ❌ | ❌ | ❌ |
| libcamera (AR1335) | ON Semiconductor AR1335 | CSI0 | ar1335 | ✅ | ✅ | ❌ | ✅ Soft ISP at 1080p30, `libcamerasrc` |
| libcamera tuning (AR1335) | ON Semiconductor AR1335 | CSI0 | ar1335 | 🚧 WiP | 🚧 WiP | ❌ | 🚧 Uncalibrated |
| microSD Card | — | SDHC2 | sdhci | ✅ | ✅ | — | ❔ Untested, no card fitted |
| MIPI DSI Display | Team Source TST070WSBE-196C 7" | DSI0 | drm/msm | ✅ | 🚧 Not supported yet | ❌ | ❔ Untested |
| OTA Rootfs Updates | — | — | — | ✅ | ✅ | 🚧 | ❌ Reflash to update |
| Sensors (IMU, magnetometer, temperature/humidity) | ST LSM6DSV, AKM AK09918C, Sensirion SHT40 | SSC I3C / I2C via the ADSP | — (sscrpcd, userspace) | 🚧 | ✅ | ✅ Kernel IIO and hwmon drivers | ❌ No `sscrpcd` |
| PCIe Expansion (M.2 Key-E) | M.2 Key-E slot | PCIe0 | qcom-pcie | ✅ | ✅ | ✅ | ❔ Untested, no card fitted |
| Remote Desktop (VNC) | — | Network | — | ✅ Multimedia images | ✅ Multimedia images | ❌ | ✅ RDP (GNOME Remote Desktop) |
| systemd-boot as ARM64 UEFI App| — | — | — | ✅ | ✅ | ✅ | ✅ |
| UFS Storage | — | UFS | ufshcd | ✅ | ✅ | ✅ IM-SOM-6491 only | ✅ |
| eMMC Storage | on-SoM 32 GB eMMC | SDHC1 | sdhci-msm | — | — | ✅ IM-SOM-6490 | — |
| USB 3.0 Type-C | NXP PTN3222 eUSB2 redriver | DWC3 (QCOM) | dwc3-qcom | ✅ Peripheral mode | ✅ Host or peripheral mode | ✅ Peripheral mode | ✅ Peripheral mode (ADB) |
| Video Encode (Iris VPU) | Qualcomm Iris VPU | — | qcom-iris | ✅ H.264 / HEVC | ✅ H.264 / HEVC | ❌ | ✅ H.264 / HEVC (GStreamer) |
| Video Decode (Iris VPU) | Qualcomm Iris VPU | — | qcom-iris | ✅ H.264 / HEVC | ✅ H.264 / HEVC | ❌ | ✅ H.264 / HEVC (GStreamer, FFmpeg for H.264) |
| Wi-Fi | NXP IW416 (Rev 2/3), NXP IW610 (Murata LBES0ZZ2LL, Rev 5 and the QCS6490 SBC) | SDIO (SDHC4) | mwifiex_sdio (IW416), moal (IW610) | ✅ | ✅ | ✅ | ❔ Untested with `moal` |
| Yocto / OpenEmbedded Master branch | — | — | — | ✅ | ✅ | ✅ | — |

## Upstreaming Status
An effort is being made into upstreaming our board and patches into Linux.
| Patch | Status | Upstream Thread |
|---|---|---|
| Team Source TST070WSBE-196C display panel | ✅ Accepted | [v2 on lore.kernel.org](https://lore.kernel.org/all/20260428-imdt-dsi-display-v2-0-cf7294b5d7d6@imd-tec.com/T/#t) |
| SDHC4 (Wi-Fi SDIO) support | Pending | [v2 on lore.kernel.org](https://lore.kernel.org/all/20260427-sm8550-sdhc4-support-v2-1-a4241f43ecd5@imd-tec.com/T/#u) |
| QCS8550 SBC device tree | ✅ Accepted | [v5 on lore.kernel.org](https://lore.kernel.org/linux-arm-msm/20260723-imdt-qcs8550-sbc-rfc-v5-0-2fb988854623@imd-tec.com/T/#t) |
| AR1335 camera sensor | Planned | — |

## Boot Chain

The boot chain used to boot into Linux is shown below.
![QCS8550 SBC boot chain](docs/OSS-boot-chain_drawio.svg)

1. **PBL** (Primary Boot Loader) — BootROM that loads the next stage (XBL) from UFS.
2. **XBL** (eXtensible Boot Loader) — Qualcomm firmware that initialises DDR, the PMIC and clocks, and sets up the early boot environment. The XBL is also responsible for implementing UEFI.
3. **abl2esp** — our open source stand-in for Qualcomm's ABL (Application Boot Loader). It's a signed binary that transitions from bare metal into a UEFI app located within the EFI partition.
4. **systemd-boot** — built as an ARM64 **UEFI application** (`BOOTAA64.EFI`) on the EFI System Partition (ESP), which is what `abl2esp` finds and starts. It boots the Boot Loader Spec entry that OSTree writes to the ESP for each deployment (`loader/entries/ostree-N.conf`), and rolls back to the previous deployment if a new one exhausts its boot counter. The device tree is selected earlier, by the UEFI firmware in step 2.
5. **Linux** — systemd-boot loads the selected deployment's UKI, which boots into the Yocto userspace on the OSTree rootfs.

## Device Tree Overlays

The board boots a multi-DTB **FIT image** (`dtb.bin`). The UEFI firmware
(`DtPlatformDxe`, boot-chain step 2) picks the FIT configuration for this board
from its CDT identity, loads the base DTB and **applies a fixed set of overlays**
before handing the device tree to the kernel. That set is the **display** panel
and the **AR1335 camera on CSI0**, plus the **CYPD6125 Type-C controller** on
Rev 5 boards, which are the only ones that have it fitted. On the QCS8550 SBC
there is also an AR1335 overlay for each of the other camera connectors,
built but not applied (see [Camera overlays](#camera-overlays)).

Which overlays are applied is defined in two places that must agree:

1. **The FIT configuration** —
   [`conf/machine/include/imdt-fit-dtb-compatible.inc`](conf/machine/include/imdt-fit-dtb-compatible.inc).
   The stems after the base DTB on the board's line are the overlays UEFI applies:

   ```
   FIT_DTB_COMPATIBLE[imdt_qcs8550-sbc] = "qcs8550-imdt-sbc qcs8550-imdt-sbc-display qcs8550-imdt-sbc-ar1335-csi0"
   #                                       └ base DTB      └ overlay ───────────┘ └ overlay ────────────────┘
   ```

   A board can match more than one entry, and the extra hyphen-separated tokens
   narrow which boards a line applies to. Rev 5 is picked out by the `subtype5`
   token, which UEFI matches against the platform-info subtype byte in the CDT
   (3 on the rev3 CDT, 5 on the rev5 one):

   ```
   FIT_DTB_COMPATIBLE[imdt_qcs8550-sbc-subtype5] = "... qcs8550-imdt-sbc-cypd6125"
   ```

   Rev 5 boards match both lines, so the narrower one is listed first — config
   nodes are written to the FIT in the order the flags are set.

2. **The built device trees** — `KERNEL_DEVICETREE` in
   [`conf/machine/imdt-8550-sbc.conf`](conf/machine/imdt-8550-sbc.conf), which must
   list the base `.dtb` and every overlay `.dtbo` you reference above so they are
   compiled and packed into the FIT.

To **change the applied overlays**, edit both lists together — e.g. to drop the
camera overlay, remove `qcs8550-imdt-sbc-ar1335-csi0` from the
`FIT_DTB_COMPATIBLE` line (leaving it in `KERNEL_DEVICETREE` just builds it
without applying it). Add a new overlay by putting its `.dtbo` in
`KERNEL_DEVICETREE` and appending its stem to the `FIT_DTB_COMPATIBLE` line. Then
rebuild and reflash (or ship an OSTree update — the FIT lives in the ESP, so a
DTB/overlay change needs the `efi` partition reflashed).

### Changing overlays on a running board

`qcom-metadata-editor` (in the default image) edits the same FIT config
directly on the board, picking from overlays already packed into the FIT —
no rebuild or reflash needed. It only rewrites which images a config entry
lists, so an overlay must already be in the FIT (built via `KERNEL_DEVICETREE`)
to be selectable. The change takes effect on the next boot.

The editor needs root, so run `adb root` first. Reading the FIT with no options
prints each config entry, numbered from `conf-1`, with its compatible string and
the images (`fdt:`) it applies:

```
Parsing /mnt/dtb/qclinux_fit.img
	 conf-1
		 compatible: qcom,qcs6490-iot
		 fdt: fdt-qcs6490-imdt-sbc.dtb fdt-qcs6490-imdt-sbc-display.dtbo
```

`-u -i <n> -f <image> -f <image> ...` replaces the image list of entry `n`, base DTB
first, then the overlays in the order they should be applied. Give one `-f` per image:
a single quoted list is stored as one bogus name and leaves UEFI with no DTB. The names are the FIT
image names: the build's file names with an `fdt-` prefix.
`-c`/`--compatible` updates the compatible string the same way.

#### QCS8550 SBC

The FIT lives on the `dtb` partition, mounted at `/mnt/dtb`. On a Rev 5 board,
entry 1 is the `subtype5` config (with the CYPD6125 overlay) and entry 2 the
generic one, so check the listing before editing.

Read the current config:

```bash
adb shell qcom-metadata-editor /mnt/dtb/qclinux_fit.img
```

Drop the camera overlay from config entry 1, leaving just the display one:

```bash
adb shell qcom-metadata-editor -u -i 1 \
    -f fdt-qcs8550-imdt-sbc.dtb \
    -f fdt-qcs8550-imdt-sbc-display.dtbo \
    /mnt/dtb/qclinux_fit.img
adb shell sync
adb shell umount /mnt/dtb
adb reboot
```

Switch J41 from the DSI panel to the LT9611UXD HDMI adapter (IM-PCA-0055-01) on a
Rev 5 board. The LT9611UXD overlay goes last, because it disables DisplayPort,
which the CYPD6125 overlay enables:

```bash
adb shell qcom-metadata-editor -u -i 1 \
    -f fdt-qcs8550-imdt-sbc.dtb \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi0.dtbo \
    -f fdt-qcs8550-imdt-sbc-cypd6125.dtbo \
    -f fdt-qcs8550-imdt-sbc-dsi-lt9611uxd.dtbo \
    /mnt/dtb/qclinux_fit.img
adb shell sync
adb shell umount /mnt/dtb
adb reboot
```

On a board that boots entry 2, give the same list without the CYPD6125 overlay
to `-i 2`.

The overlay choices for the J41 display connector are:

| Display on J41 | Overlay |
|---|---|
| IM-MSC-0006 7" DSI panel (default) | `fdt-qcs8550-imdt-sbc-display.dtbo` |
| LT9611UXD DSI to HDMI adapter (IM-PCA-0055-01) | `fdt-qcs8550-imdt-sbc-dsi-lt9611uxd.dtbo` |
| LT9611UXD adapter on DSI0 only, up to 4K30 | `fdt-qcs8550-imdt-sbc-dsi-lt9611uxd-single.dtbo` |
| Nothing fitted | none |

Apply only one display overlay at a time. The HDMI adapter runs DSI0 and DSI1
as a dual DSI pair and supports up to 3840x2160 at 60 Hz. Its firmware ships as
`lt9611c-firmware`; a blank adapter is flashed by the driver on its first boot,
which takes about 2.5 minutes before the display comes up.

The single DSI overlay drives the adapter from DSI0 into port A alone and
supports up to 3840x2160 at 30 Hz. It leaves DSI1 free. Swap it in for
`-dsi-lt9611uxd.dtbo` in the list above when the dual DSI overlay gives no
picture at 1080p. It was checked at 1080p60 on a Rev 5 board with a Dell
SE2722HX. The dual DSI overlay is still needed for 4K60.

##### Camera overlays

Each of the eight camera connectors has its own AR1335 (IM-CCM-0009) overlay.
The FIT applies only `-csi0` by default. Apply an overlay for each connector
that has a camera fitted, in any combination:

| Connector | Board label | Overlay | Sensor I2C |
|---|---|---|---|
| J40 | CSI 0 | `fdt-qcs8550-imdt-sbc-ar1335-csi0.dtbo` (default) | CCI0 bus 0 |
| J57 | CSI 1 | `fdt-qcs8550-imdt-sbc-ar1335-csi1.dtbo` | CCI2 bus 0 |
| J35 | CSI 2 | `fdt-qcs8550-imdt-sbc-ar1335-csi2.dtbo` | CCI0 bus 1 |
| J58 | CSI 3 | `fdt-qcs8550-imdt-sbc-ar1335-csi3.dtbo` | CCI1 bus 0 |
| J59 | CSI 4 | `fdt-qcs8550-imdt-sbc-ar1335-csi4.dtbo` | CCI1 bus 1, TCA9546A channel 0 |
| J60 | CSI 5 | `fdt-qcs8550-imdt-sbc-ar1335-csi5.dtbo` | CCI1 bus 1, TCA9546A channel 1 |
| J61 | CSI 6 | `fdt-qcs8550-imdt-sbc-ar1335-csi6.dtbo` | CCI1 bus 1, TCA9546A channel 2 |
| J62 | CSI 7 | `fdt-qcs8550-imdt-sbc-ar1335-csi7.dtbo` | CCI1 bus 1, TCA9546A channel 3 |

CSI4 to CSI7 share the always-on camera I2C bus through a TCA9546A I2C switch at
0x74, so every sensor keeps the AR1335 address 0x36.

> [!IMPORTANT]
> Apply overlays only for connectors with a camera fitted. If one of the
> applied overlays has no sensor behind it, CAMSS links none of the cameras,
> and the pipeline service fails with "none linked to a CSI PHY".

Up to five cameras can stream at once, one for each of the five CSIDs. The
QCS8550's CSI6 and CSI7 PHYs are documented as two-lane, but the overlays run
four lanes on J61 and J62 as the board wires them, and CSI7 streams at full
resolution like the others.

For example, with cameras on CSI2, CSI3, CSI5 and CSI7 of a Rev 5 board:

```bash
adb shell qcom-metadata-editor -u -i 1 \
    -f fdt-qcs8550-imdt-sbc.dtb \
    -f fdt-qcs8550-imdt-sbc-display.dtbo \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi2.dtbo \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi3.dtbo \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi5.dtbo \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi7.dtbo \
    -f fdt-qcs8550-imdt-sbc-cypd6125.dtbo \
    /mnt/dtb/qclinux_fit.img
adb shell sync
adb shell umount /mnt/dtb
adb reboot
```

Some AR1335 modules have an autofocus lens, driven by a DW9718S voice coil
motor driver at 0x0c on the sensor's I2C bus. Each connector has a second
overlay, `fdt-qcs8550-imdt-sbc-ar1335-csiN-vcm.dtbo`, that adds the actuator
and links it to the sensor. Apply it after the camera overlay, and only for a
module that has the actuator: the camera works the same without it, with a
fixed focus. With it, the lens appears as a V4L2 sub-device with a
`focus_absolute` control (0 to 1023). For example, CSI2 with its actuator:

```bash
    -f fdt-qcs8550-imdt-sbc-ar1335-csi2.dtbo \
    -f fdt-qcs8550-imdt-sbc-ar1335-csi2-vcm.dtbo \
```

On a board that boots entry 2, give the same list without the CYPD6125 overlay
to `-i 2`. To make a camera set the default for a build instead, list its
overlays on the `imdt_qcs8550-sbc` lines of
[`imdt-fit-dtb-compatible.inc`](conf/machine/include/imdt-fit-dtb-compatible.inc).

##### LT9611UXD firmware

The driver only flashes an adapter that has no firmware. An adapter that
already has other firmware keeps it, and the stock Lontium firmware does not
decode video on this adapter. Both the stock and the shipped firmware report
version `0x0101`, so reflash any adapter you have not flashed from this image.

Check the version the bridge reports:

```bash
adb shell 'cat /sys/bus/i2c/devices/*-0049/firmware'
```

Reflash it from `/lib/firmware/Lontium/lt9611c_fw.bin`, which `lt9611c-firmware`
installs. This takes about 2.5 minutes and the display drops while it runs.
Reboot when it returns:

```bash
adb root
adb shell 'for f in /sys/bus/i2c/devices/*-0049/firmware; do echo 1 > $f; done'
adb reboot
```

To flash another image without rebuilding, put it in a directory as
`Lontium/lt9611c_fw.bin` and point the firmware loader at that directory first:

```bash
adb shell mkdir -p /tmp/fw/Lontium
adb push LT9611UXD_DSI_2Port_LaneSwap_V1.1.bin /tmp/fw/Lontium/lt9611c_fw.bin
adb shell 'echo -n /tmp/fw > /sys/module/firmware_class/parameters/path'
adb shell 'for f in /sys/bus/i2c/devices/*-0049/firmware; do echo 1 > $f; done'
adb shell 'echo -n "" > /sys/module/firmware_class/parameters/path'
adb reboot
```

`dmesg` shows `lt9611c firmware upgrade success` with the CRC when it is done.

#### QCS6490 SBC

The FIT is on the A/B partitions `dtb_a` and `dtb_b`, which are not mounted by
default. It has two config entries: 1 for SoM 01 and 2 for SoM 02, which UEFI
picks from the CDT (see [SoM revision](#som-revision)). Edit the entry for
your SoM, `-i 1` or `-i 2`, in both slots so the board boots the same device
tree whichever slot it uses:

```bash
adb shell 'mkdir -p /mnt/dtb; for p in dtb_a dtb_b; do
  mount /dev/disk/by-partlabel/$p /mnt/dtb &&
  qcom-metadata-editor -u -i 1 \
    -f fdt-qcs6490-imdt-sbc.dtb -f fdt-qcs6490-imdt-sbc-display.dtbo \
    /mnt/dtb/qclinux_fit.img && sync; umount /mnt/dtb; done'
adb reboot
```

The overlay choices for the J41 display connector are:

| Display on J41 | Image list |
|---|---|
| TST070WSBE-196C 7" DSI panel (default) | `fdt-qcs6490-imdt-sbc.dtb fdt-qcs6490-imdt-sbc-display.dtbo` |
| ST B-LCDAD-HDMI1 DSI to HDMI adapter | `fdt-qcs6490-imdt-sbc.dtb fdt-qcs6490-imdt-sbc-dsi-hdmi.dtbo` |
| LT9611UXD DSI to HDMI adapter (IM-PCA-0055-01) | `fdt-qcs6490-imdt-sbc.dtb fdt-qcs6490-imdt-sbc-dsi-lt9611uxd.dtbo` |
| Nothing fitted | `fdt-qcs6490-imdt-sbc.dtb` |

Apply only one display overlay at a time: they all drive DSI0 and GPIO 44. To check a
slot, mount it as above and run `qcom-metadata-editor /mnt/dtb/qclinux_fit.img`.

## UFS Layout

Everything lives on a single onboard UFS device, partitioned across
six **LUNs** per the Qualcomm convention. The GPT layout is generated from
[`partitions.conf`](https://github.com/imd-tec/imdt-qcom-ptool/blob/master/platforms/qcs8550-hdk/ufs/partitions.conf)
in [`imdt-qcom-ptool`](https://github.com/imd-tec/imdt-qcom-ptool) and flashed by [QDL](#qdl).

| LUN | Responsible for |
|---|---|
| 0 | EFI System Partition and the OSTree rootfs (see below). |
| 1 / 2 | XBL |
| 3 | Configuration Data Table (`cdt`) and DDR training (`ddr`). |
| 4 | The bulk of the boot firmware — `abl` (our `abl2esp`), `uboot_env`, TrustZone, hypervisor, AOP, CPU subsystem, DSP and device config. |
| 5 | Modem (Unused) |

### LUN 0

| Partition | Size | Contents |
|---|---|---|
| `efi` | 512 MiB | EFI System Partition — systemd-boot (`BOOTAA64.EFI`), the OSTree Boot Loader Spec entries (`loader/entries/ostree-N.conf`) and the per-deployment kernels (UKIs). Mounted at `/boot` at runtime so OSTree can manage it. |
| `otaroot` | ~44 GiB | The OSTree rootfs (ext4 label `otaroot`): one physical filesystem holding `/ostree/repo` and the hard-linked deployments. OSTree stages a new deployment in place and rolls back to the previous one — no A/B partition swap. The old `rootfs_b` A/B twin was removed and folded into this partition, and `resize-fs` grows the filesystem to fill it on first boot so a second full deployment fits. |
| `misc` | 1 MiB | Unused under OSTree (rollback is via the systemd-boot BLS boot counter, not a boot-control block). |

## Hardware Testing

Every commit is automatically tested on a physical IMDT 8550 SBC via [LAVA](https://lava.readthedocs.io/). Both the `qcom-minimal-image` and `qcom-multimedia-image` builds are deployed and tested in turn. Each run executes these jobs in sequence:

1. **OSTree deploy** — pushes the freshly built OSTree commit to the board over ssh, stages it as a new deployment, reboots and verifies the board came up on it with its boot counter cleared
2. **System tests** — checks kernel health, systemd state, hardware subsystems (GPU, BT, RTC, IOMMU, I2C, hwrng), Wi-Fi, camera streaming, and SD card over SSH
3. **AR1335 frame capture** — captures a raw frame from the CSI0 camera and de-mosaics it to a 1080p PNG

See [docs/lava-tests.md](docs/lava-tests.md) for the full list of test cases.

## References

[1] [IMDT - QCS8550 SBC Datasheet rev 1.2](https://132746293-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2FZvb1NVc2NQ09Xi4V8tb6%2Fuploads%2F4MwJ4jR2lujBBEVCaqCn%2FIMDT%20-%20QCS8550%20SBC%20Datasheet%20ver%201.2.pdf?alt=media&token=5371ed60-a7dd-4a76-92ca-22f02fe01d8b)

## Downloading prebuilt release images

If you don't need to build from source, every tagged release publishes one
self-contained flash tarball per image on the
[GitHub Releases page](../../releases), holding the partition images, boot
firmware, flash XMLs and QDL programmer:

| Board | Image | Asset |
|---|---|---|
| QCS8550 | minimal | `qcom-minimal-image-imdt-8550-sbc.rootfs.qcomflash.tar.gz` |
| QCS8550 | multimedia | `qcom-multimedia-image-imdt-8550-sbc.rootfs.qcomflash.tar.gz` |
| QCS8550 | multimedia with proprietary components | `qcom-multimedia-proprietary-image-imdt-8550-sbc.rootfs.qcomflash.tar.gz` |
| QCS6490 | minimal (IM-SOM-6490, eMMC) | `qcom-minimal-image-imdt-6490-sbc.rootfs.qcomflash.tar.gz` |
| QCS6490 | minimal (IM-SOM-6491, UFS) | `qcom-minimal-image-imdt-6490-sbc.rootfs.qcomflash-ufs.tar.gz` |
| QCS8550 | [Ubuntu 26.04 desktop](#ubuntu-images) | `ubuntu-desktop-imdt-8550-sbc.qcomflash.tar.zst` |
| QCS6490 | [Ubuntu 26.04 desktop](#ubuntu-images) | `ubuntu-desktop-imdt-6490-sbc.qcomflash.tar.zst` |

Each image also has a `.rootfs.manifest` asset listing its packages.

For [your own Ubuntu rootfs](#building-a-product-rootfs), releases also carry
the generic `ubuntu-26.04-desktop-arm64.tar.zst` and, per board,
`qcom-minimal-image-<machine>.rootfs.ubuntu-bsp.tar.zst` and
`qcom-minimal-image-<machine>.rootfs.qcomflash-boot.tar.gz`.

```bash
base="https://github.com/imd-tec/meta-imdt-qcom-oss/releases/latest/download"
name="qcom-minimal-image-imdt-8550-sbc.rootfs.qcomflash.tar.gz"
wget "$base/$name"
tar -xzf "$name"
```

This extracts to `qcom-minimal-image-imdt-8550-sbc/`. To grab a specific
release instead of the latest, replace `latest/download` with
`download/<tag>` (e.g. `download/v1.2.3`).

You can then flash the extracted images with [QDL](#qdl).

## Prerequisites

This process has been tested on machines with the following parameters:

- Ubuntu 22.04
- Docker Engine v24.02
- 8 Core / 16 Threads Processor
- 64GiB RAM
- At least 500GB of disk space on an ext4 formatted drive
- Python3 installed
- Git LFS installed (`sudo apt install git-lfs`) — this layer stores the boot
  firmware, NON-HLOS binary, Wi-Fi/BT firmware and documentation images in
  Git LFS, so the build will fail with LFS pointer files instead of real
  binaries if it isn't set up before cloning

It's recommended that anything older than Ubuntu 22.04 isn't used due to quirks with Docker security.

## Building release images

This section describes the process for building the release images from source.

### Prerequisites

This needs to be performed once on your machine:

```bash
sudo apt install git-lfs
git lfs install
git clone https://github.com/imd-tec/meta-imdt-qcom-oss.git
python3 -m venv venv
. venv/bin/activate
pip3 install kas
```

> [!NOTE]
> `git lfs install` must be run before cloning. If you have already cloned the
> repository without Git LFS, run `git lfs pull` inside it to fetch the real
> binaries.

Once this has been completed, you can then restore the python environment using:

```bash
. venv/bin/activate
```

### Building

To build a bleeding edge image which tracks the master branch of all meta layers:

```bash
# Minimal image
kas-container build --update meta-imdt-qcom-oss/kas/imdt-8550-minimal.yml

# Multimedia image (adds Weston + GStreamer media stack)
kas-container build --update meta-imdt-qcom-oss/kas/imdt-8550-multimedia.yml

# Multimedia image with Qualcomm's proprietary multimedia stack
kas-container build --update meta-imdt-qcom-oss/kas/imdt-8550-multimedia-proprietary.yml

# All 8550 images in a single build (shares the common package set)
kas-container build --update meta-imdt-qcom-oss/kas/imdt-8550-all.yml

# 6490 minimal image
kas-container build --update meta-imdt-qcom-oss/kas/imdt-6490-minimal.yml

# Both boards in one multiconfig build — minimal only, or every image.
# Used by CI; each board lands in its own build/tmp-<machine>/ directory.
kas-container build --update meta-imdt-qcom-oss/kas/imdt-minimal.yml
kas-container build --update meta-imdt-qcom-oss/kas/imdt-all.yml
```

> [!NOTE]
> Images record the layer version in `/etc/os-release` as
> `META_IMDT_QCOM_OSS_VERSION`. CI resolves it with `git describe`; a local
> build gets the `0.0.0` placeholder unless you pass the value in, e.g.
> `kas-container --runtime-args "-e META_IMDT_LAYER_VERSION=$(git -C meta-imdt-qcom-oss describe --tags --always --dirty)" build ...`


Bleeding edge builds can fail from time-to-time. If you wish to build a known working Kas configuration you can use the below command:

```bash
wget https://github.com/imd-tec/meta-imdt-qcom-oss/releases/latest/download/qcom-imdt-images-kas-dump.yml
kas-container build qcom-imdt-images-kas-dump.yml
```

### Disabling Modem Manager

This may not be necessary if the host machine does not have the ModemManager service running. This is to stop the ModemManager configuring the Qualcomm device as a modem, if it sees the Qualcomm device as a modem.

```bash
sudo systemctl stop ModemManager.service
```

### Boot SBC into Emergency Download (EDL) mode

To boot the SBC into EDL mode, do the following:

1. Power on the board via the DC Jack or the USB PD port
2. Press and hold the USB BOOT button
3. Press the Reset button for 1-2 seconds whilst the USB BOOT button is held
4. For some boards you may also need to press the PON key
5. Release the USB BOOT button

Refer to [Connectors - Top Side](#11-connectors---top-side) to see the location of the USB BOOT and Reset buttons.

## Deploying images

It's recommended to use a Linux host for deploying images as QDL is complicated to build for Windows and instructions aren't going to be provided by IMDT.

### QDL

QDL can be used as a replacement for PCAT for customers without access to Qualcomm tools.

#### Building QDL

Run these commands on your host machine outside of Docker:

```bash
sudo apt install libxml2-dev libusb-1.0-0-dev help2man meson libzip-dev
git clone https://github.com/danielkutik/qdl.git 
cd qdl
meson setup build
meson compile -C build
sudo cp build/qdl /usr/bin/
```

#### QDL bash function 

Append the below bash function to your `.bashrc` file:

```bash
flash_qcs8550_sbc() {
    local image="${1:?Usage: flash_qcs8550_sbc <image-name> <rev3|rev5>}"
    local rev="${2:?Usage: flash_qcs8550_sbc <image-name> <rev3|rev5>}"
    local dir="${image}-imdt-8550-sbc.rootfs.qcomflash"
    # A release tarball extracts without the .rootfs.qcomflash suffix.
    [ -d "$dir" ] || dir="${image}-imdt-8550-sbc"
    # Program the CDT for this board revision (written to the cdt partition).
    cp "${dir}/cdt_imdt_8550_sbc_${rev}.bin" "${dir}/cdt.bin"
    qdl -i "${dir}/" "${dir}/xbl_s_devprg_ns.melf" "${dir}/rawprogram"*.xml "${dir}/patch"*.xml
}
```

#### Programming the CDT

The **CDT** identifies the board to UEFI (board-id + oem-id), which the FIT DTB
selection matches to load the correct device tree. There is one per board
revision, and `flash_qcs8550_sbc` writes the matching one to the `cdt` partition
from the `rev3`/`rev5` argument you pass it — so it is programmed as part of the
normal flash.

To reprogram only the CDT on an already-flashed board, flash the LUN-3 program
file alone:

```bash
dir=<image>-imdt-8550-sbc.rootfs.qcomflash
cp "${dir}/cdt_imdt_8550_sbc_rev3.bin" "${dir}/cdt.bin"   # or rev5
qdl -i "${dir}/" "${dir}/xbl_s_devprg_ns.melf" "${dir}/rawprogram3.xml"
```

#### Flashing an image

Please make sure that the board is powered and in EDL as per [these instructions](#boot-sbc-into-emergency-download-edl-mode).

After unzipping a prebuilt image or an image you have built yourself, pass the
image name and your board revision (`rev3` or `rev5`):

```bash
# Flash the minimal image onto a rev5 board
flash_qcs8550_sbc qcom-minimal-image rev5
```

### Ubuntu images

CI also builds an Ubuntu 26.04 desktop image for each board (GNOME on
Wayland, RDP remote desktop, OpenSSH, ADB over USB, NetworkManager and the same
tools as the Yocto images). The userspace comes from `ubuntu-base` and
[debos](https://github.com/go-debos/debos)
([`ubuntu/`](ubuntu/)); the kernel, modules, firmware and boot firmware come
from the Yocto minimal image. Every CI run uploads them as workflow artifacts,
and tagged releases attach them as `ubuntu-desktop-<machine>.qcomflash.tar.zst`.

The tarball flashes like a Yocto image:

```bash
tar --zstd -xf ubuntu-desktop-imdt-8550-sbc.qcomflash.tar.zst
flash_qcs8550_sbc ubuntu-desktop rev5

tar --zstd -xf ubuntu-desktop-imdt-6490-sbc.qcomflash.tar.zst
flash_qcs6490_sbc ubuntu-desktop
```

The display logs in to the desktop as `ubuntu` automatically (set in
`/etc/gdm3/custom.conf`). For SSH and the console, log in as `ubuntu` or
`root`, both with password `oelinux123`. The rootfs grows to fill its
partition on first boot.

`qcom-metadata-editor` is included, and on the QCS8550 the `dtb` partition is
mounted at `/mnt/dtb`, so the [overlay commands](#changing-overlays-on-a-running-board)
work as on the Yocto images (with `sudo` instead of `adb shell`). On the
QCS6490, mount `dtb_a` or `dtb_b` yourself.

#### Remote desktop over RDP

GNOME Remote Desktop is set up on two ports, both with the RDP credentials
`ubuntu` / `oelinux123` and a TLS certificate generated on the board. It is
faster than VNC.

| Port | Mode | What you get |
|---|---|---|
| 3390 | Desktop sharing | The desktop already logged in on the display, enabled on its first login |
| 3389 | Remote login | A new session of its own, from the GDM login screen; works without a monitor |

```bash
# Linux (FreeRDP); Remmina, Windows Remote Desktop and Windows App also work
xfreerdp3 /v:<board-ip>:3390 /u:ubuntu /p:oelinux123 /cert:ignore /dynamic-resolution
```

To change the RDP credentials on the board:

```bash
grdctl rdp set-credentials <user> <password>                # desktop sharing
sudo grdctl --system rdp set-credentials <user> <password>  # remote login
```

Limitations:
- The kernel is the Yocto one, so apt never installs or updates a kernel
  (`linux-image-*` and `linux-firmware` are pinned out). Reflash to update it.
- Ubuntu has no `fastrpc` package, so the image builds Qualcomm's
  [fastrpc](https://github.com/qualcomm/fastrpc) 1.0.8, the same release as
  Yocto. `cdsprpcd` and `adsprpcd` start from udev, and users in the
  `fastrpc` group (`ubuntu` is) can open the DSPs, e.g.
  `fastrpc_test -d 3 -U 1 -a v75`. The SSC sensors (`sscrpcd`) are not
  available.
- No snaps are preinstalled, as they can't be seeded at build time. `snapd`
  is, so install them on the board, e.g. `sudo snap install firefox`. The
  kernel has no AppArmor, so snaps run with partial confinement.

To build one locally from a minimal image build:

```bash
./meta-imdt-qcom-oss/ubuntu/build-rootfs.sh out
d=build/tmp-imdt-8550-sbc/deploy/images/imdt-8550-sbc
sudo ./meta-imdt-qcom-oss/ubuntu/assemble.sh imdt-8550-sbc \
    out/ubuntu-26.04-desktop-arm64.tar.zst \
    $d/qcom-minimal-image-imdt-8550-sbc.rootfs.ubuntu-bsp.tar.zst \
    $d/qcom-minimal-image-imdt-8550-sbc.rootfs.qcomflash-boot.tar.gz \
    out
```

`assemble.sh` checks the result before packing it: no drivers in the
initramfs that need firmware from the rootfs, no device nodes outside `/dev`,
file capabilities kept, no SSH host keys or machine-id baked in, first-boot
key generation enabled, FastRPC present, and a clean `e2fsck`.

#### Building a product rootfs

The evaluation image is meant to be changed on the board. A product image
instead needs its packages, files and settings built in, and may not want the
desktop or RDP. Keep that in your own repo as a debos recipe that starts from
the generic rootfs, like [`ubuntu/examples/product/`](ubuntu/examples/product/):

1. It unpacks `ubuntu-26.04-desktop-arm64.tar.zst` (from a release, or
   `build-rootfs.sh`).
2. It adds packages with an `apt` step, files with an `overlay` step, and
   local `.deb`s from `debs/`.
3. With `-t desktop:false`, it boots to a console without remote desktop.
4. It packs `product-arm64.tar.zst`, which `assemble.sh` turns into a
   flashable bundle with the release's board files.

```bash
cp ubuntu-26.04-desktop-arm64.tar.zst ubuntu/examples/product/
docker run --rm --privileged --tmpfs /dev/shm:exec -v /dev:/dev \
    -v "$PWD/ubuntu/examples/product:/recipes" -v "$PWD/out:/artifacts" -w /artifacts \
    ghcr.io/go-debos/debos:latest --disable-fakemachine --artifactdir /artifacts \
    /recipes/product.yaml
sudo BUNDLE_NAME=product ./ubuntu/assemble.sh imdt-8550-sbc out/product-arm64.tar.zst \
    qcom-minimal-image-imdt-8550-sbc.rootfs.ubuntu-bsp.tar.zst \
    qcom-minimal-image-imdt-8550-sbc.rootfs.qcomflash-boot.tar.gz out
```

This writes `out/product-imdt-8550-sbc.qcomflash.tar.zst`, which flashes with
`flash_qcs8550_sbc product rev5`.

### Flashing the QCS6490 SBC

The QCS6490 SoM comes in two storage variants, and each has its own flash
tarball built from the same image:

| SoM | Storage | Tarball | Extracts to |
|---|---|---|---|
| IM-SOM-6490 | 32 GB eMMC | `<image>-imdt-6490-sbc.rootfs.qcomflash.tar.gz` | `<image>-imdt-6490-sbc/` |
| IM-SOM-6491 | 128 GB UFS 3.1 | `<image>-imdt-6490-sbc.rootfs.qcomflash-ufs.tar.gz` | `<image>-imdt-6490-sbc-ufs/` |

Both variants are flashed with the `prog_firehose_ddr.elf` programmer, with
`-s emmc` or `-s ufs`. The UFS tarball lays the images out across UFS LUNs 0-5,
like the RB3 Gen 2, with the same partitions as the eMMC layout. rootfs grows
to fill LUN0 at flash time.

Flash the tarball that matches the SoM. The eMMC tarball does not boot an
IM-SOM-6491, and the UFS tarball does not boot an IM-SOM-6490. Both SoMs run
the same kernel and device tree, which describes the eMMC and the UFS; the
one that is not fitted fails to probe.

#### SoM revision

The SoM revision is not readable from hardware, so it is set by the CDT,
which UEFI uses to pick the FIT config. SoM 02 changes the camera routing,
so a board with the wrong CDT boots a device tree for the other revision.

| SoM | CDT | CDT major version | FIT config |
|---|---|---|---|
| 01 | `cdt_core_kit.bin` | 1 | `qcom,qcs6490-iot` |
| 02 (default) | `cdt_imdt_6490_som2.bin` | 2 | `qcom,qcs6490-iot-r2.0` |

`flash_qcs6490_sbc` writes the CDT for the revision you pass it, `som2` by
default. To reprogram only the CDT, copy the one you want to `cdt.bin` and
flash the rawprogram file that holds the `cdt` partition (`rawprogram3.xml`
for UFS):

```bash
dir=<image>-imdt-6490-sbc-ufs
cp "${dir}/cdt_core_kit.bin" "${dir}/cdt.bin"   # or cdt_imdt_6490_som2.bin
qdl -s ufs -i "${dir}/" "${dir}/prog_firehose_ddr.elf" "${dir}/rawprogram3.xml"
```

To read the revision from Linux, check the CDT major version:

```bash
mount -t debugfs none /sys/kernel/debug 2>/dev/null
echo $(( $(cat /sys/kernel/debug/qcom_socinfo/platform_version) >> 16 ))
```

This prints `1` on SoM 01 and `2` on SoM 02.

#### Provisioning the UFS (IM-SOM-6491 only)

A factory-blank UFS has no LUNs, so it must be provisioned once before its
first flash. Use Qualcomm's QCS6490 provisioning package, as for the RB3 Gen 2.
Its `provision_1_3.xml` creates the boot LUNs at 16 MB, which the UFS layout
needs; `provision_1_2.xml` is too small for it. LUN0 grows to fill the device.

With the board in EDL:

```bash
wget https://artifacts.codelinaro.org/artifactory/codelinaro-le/Qualcomm_Linux/QCS6490/provision.zip
unzip provision.zip -d provision
qdl -s ufs provision/prog_firehose_ddr.elf provision/provision_1_3.xml
```

`qdl` reports `UFS provisioning succeeded`. The board resets and, with nothing
to boot yet, comes back in EDL, so flash the UFS tarball as below. Provisioning
erases the whole UFS, so only repeat it to recover a device whose LUN layout is
wrong.

Do not pass `qdl` the `-l` (`--finalize-provisioning`) option. It locks the
UFS configuration permanently, and `qdl` refuses it for this XML, which leaves
the configuration unlocked.

#### QDL bash function

Append the below bash function to your `.bashrc` file:

```bash
flash_qcs6490_sbc() {
    local image="${1:?Usage: flash_qcs6490_sbc <image-name> [emmc|ufs] [som2|som1]}"
    local storage="${2:-emmc}"
    local som="${3:-som2}"
    local cdt
    local suffix=""
    case "$storage" in
    emmc) ;;
    ufs) suffix="-ufs" ;;
    *) echo "storage must be emmc or ufs" >&2; return 1 ;;
    esac
    case "$som" in
    som1) cdt=cdt_core_kit.bin ;;
    som2) cdt=cdt_imdt_6490_som2.bin ;;
    *) echo "SoM revision must be som1 or som2" >&2; return 1 ;;
    esac
    local dir="${image}-imdt-6490-sbc${suffix}"
    # The eMMC tree a build leaves unpacked has the .rootfs.qcomflash suffix.
    [ -d "$dir" ] || [ "$storage" = ufs ] || dir="${image}-imdt-6490-sbc.rootfs.qcomflash"
    [ -d "$dir" ] || { echo "$dir not found, extract the tarball first" >&2; return 1; }
    # Program the CDT for this SoM revision (written to the cdt partition).
    cp "${dir}/${cdt}" "${dir}/cdt.bin"
    qdl -s "$storage" -i "${dir}/" "${dir}/prog_firehose_ddr.elf" "${dir}/rawprogram"*.xml "${dir}/patch"*.xml
}
```

#### Flashing an image

Please make sure that the board is powered and in EDL as per [these instructions](#boot-sbc-into-emergency-download-edl-mode).

After unzipping a prebuilt image or an image you have built yourself, pass the
image name, `ufs` for an IM-SOM-6491, and `som1` for a SoM 01:

```bash
# IM-SOM-6490 (eMMC)
tar -xzf qcom-minimal-image-imdt-6490-sbc.rootfs.qcomflash.tar.gz
flash_qcs6490_sbc qcom-minimal-image

# IM-SOM-6491 (UFS)
tar -xzf qcom-minimal-image-imdt-6490-sbc.rootfs.qcomflash-ufs.tar.gz
flash_qcs6490_sbc qcom-minimal-image ufs

# IM-SOM-6490 SoM 01 (eMMC)
flash_qcs6490_sbc qcom-minimal-image emmc som1
```

A build writes both tarballs to the deploy directory,
`build/tmp-imdt-6490-sbc/deploy/images/imdt-6490-sbc/`. Extract the UFS one
before flashing, as the build only keeps the eMMC tree unpacked.

> [!TIP]
> `--skipblock=sha256` performs a read and then computes the hash to
> check if a block needs updating, this can dramatically improve
> programming speed. This feature is available in qdl verions above v2.8.

## Working with the board

### Powering the Board

See the [datasheet](#references) for power connection.

For access to the serial console, the USB to Serial adapter must be connected to the host machine. Once the board has finished booting, which takes about 10-15 seconds, the login prompt should appear in the serial console:

```
imdt-qcs8550-sbc login:
```

As the images use the [meta-qcom-distro](https://github.com/qualcomm-linux/meta-qcom-distro) distribution, log in over the serial console with the username `root` and the password `oelinux123`.

### Connecting to the Debug Serial Consoles

When connected to a Linux host system, the serial ports will appear as USB devices (typically `/dev/ttyUSB0` and `/dev/ttyUSB1`). On Ubuntu systems, the serial consoles can be accessed using GTKTerm. Adding the current user to the `dialout` group will allow serial port access without requiring super-user privileges:

```bash
sudo apt install gtkterm
sudo usermod -a -G dialout <username>
# Log out and back in for the change to take effect
```

The screenshot below shows the serial port settings:

![Serial port settings](docs/serial-port-settings.png)

### Android Debug Bridge (ADB)

ADB is a command line tool used to communicate with devices running the ADB daemon. It can be used to launch a shell on the host which can be used to execute commands on the device.

#### Setting up ADB

Install ADB on the host machine:

```bash
sudo apt-get install adb
```

Check connected devices with ADB:

```bash
adb devices
```

Because the images use the [meta-qcom-distro](https://github.com/qualcomm-linux/meta-qcom-distro) distribution, the ADB daemon runs unprivileged by default. To gain a root shell, restart the daemon as root first:

```bash
adb root
```

#### Development Workflow using ADB

Once the device is connected to the ADB server on the host machine, shell commands can then be issued from the host machine to the device. The device filesystem can then be accessed using `adb push` or `pull`. And a terminal can be launched on the device using `adb shell`.

Copying files onto the device:

```bash
adb push /path/to/application /data/
```

Launch ADB shell:

```bash
adb shell
```

### Using the Display
> [!WARNING]
> On some SBCs the panel will flicker, this is
> being investigated.

The following section describes how to connect IMDT's display to the QCS8550 SBC. The IMDT DSI display is supported, and HDMI displays are supported through the LT9611UXD DSI to HDMI adapter (IM-PCA-0055-01); see [Changing overlays on a running board](#changing-overlays-on-a-running-board) to select it. For more information about display connection see the [datasheet](#references).

To use the IMDT display (PN:IM-MSC-0006), IMDT's IM-PCA-0029 DSI adapter must be connected to the display using the display flex cables. Once connected, the adapter can then be connected to the SBC display connector as shown in the following image:

![Display connection](docs/display-connection.jpg)

#### Adjusting the backlight brightness

The panel backlight is exposed through the standard Linux backlight sysfs interface. The current brightness can be changed at runtime by writing a value to `/sys/class/backlight/backlight/brightness`:

```bash
echo value > /sys/class/backlight/backlight/brightness
```

For example, to set a low brightness level:

```bash
echo 20 > /sys/class/backlight/backlight/brightness
```

The maximum supported value can be read from `/sys/class/backlight/backlight/max_brightness`. Note that the panel draws a significant amount of power at high brightness levels, so it is recommended to keep the brightness low (under 30) unless higher brightness is required.

### Remote Desktop

Every image with Weston can be used with **no display attached**: a full
desktop over VNC, keyboard and mouse included, served by a systemd service that
is enabled by default. It behaves like the VNC server on a desktop Linux
machine independent of `weston.service` and the physical display.

```sh
# on the board, once
passwd weston

# from your PC
vncviewer <board-ip>:5900          # log in as user 'weston'
```

Sessions are authenticated and encrypted with RSA-AES, whose key is generated
in memory at start-up, so no certificate is stored on the board. Clients too
old for RSA-AES can use TLS instead.

> [!NOTE]
> The remote desktop is a **second, independent desktop**, not a copy of the
> local screen. Mirroring or extending the local display needs a single 
> compositor serving both outputs;

See **[docs/remote-desktop.md](docs/remote-desktop.md)** for configuration, the
login and encryption model, and how it is assembled.


### Streaming from MIPI Cameras

#### Streaming from AR1335

To stream from the AR1335 (PN:IM-CCM-0009) it must first be connected to the SBC board whilst the board is powered off. For example, here is an AR1335 connected to CSI4:

![AR1335 connected to CSI4](docs/ar1335-csi4.jpg)

For additional information see the [datasheet](#references) for connection details.

Once the AR1335 has been connected the board can then be powered on.
Then apply the overlay for the connector it is on, as described in
[Camera overlays](#camera-overlays). CSI0 is applied by default.

CSI0 is tested on the LAVA boards. CSI2, CSI3, CSI5 and CSI7 are tested
streaming together on a Rev 5 board. CSI1, CSI4 and CSI6 have their overlays
but have not had a camera fitted yet.

#### Streaming with V4L2

The media pipelines are configured automatically at boot by the
`qcs8550-ar1335.service` systemd service, which runs the
`/usr/sbin/qcs8550-ar1335.sh` `media-ctl` setup script once the
camss media device is available. No manual setup step is required.

The script sets up a pipeline for every AR1335 it finds, in CSI order. Each
camera gets its own CSID and VFE (`csiphyN -> csidI -> vfeI_rdi0`), and the
script prints the video device for each one. Check them with:

```bash
systemctl status qcs8550-ar1335.service
```

```
Pipeline created for ar1335 2-0036 on CSI2 (msm_csid0): /dev/video2
Pipeline created for ar1335 3-0036 on CSI3 (msm_csid1): /dev/video5
Pipeline created for ar1335 6-0036 on CSI5 (msm_csid2): /dev/video8
Pipeline created for ar1335 8-0036 on CSI7 (msm_csid3): /dev/video11
```

Each pipeline runs at the sensor's full resolution (4208 × 3120, raw Bayer
`SGRBG10P`). Stream frames into memory from one of the video devices:

```bash
v4l2-ctl -d /dev/video2 --stream-mmap
```

The video device numbers depend on the overlays applied, so take them from the
service output, or run `/usr/sbin/qcs8550-ar1335.sh` again to print them.
All the cameras can stream at the same time, at about 29 fps each.

On the QCS6490 SBC (SoM 01) there is an AR1335 overlay for each of
carrier CSI0 to CSI3 (J40, J57, J35, J58),
`qcs6490-imdt-sbc-ar1335-csi0` to `-csi3`. Only one can be applied at a
time, and the FIT applies `-csi2` by default. Select another one in the
`qcom_qcs6490-iot` line of `imdt-fit-dtb-compatible.inc`. CSI4 (J59) is
not supported, as its I2C does not reach the 6490 SoM.

SoM 02 routes the connectors to other CSI PHYs and moves two camera
resets, so it has its own overlays, `qcs6490-imdt-sbc-som2-ar1335-csi0`
to `-csi3`. The SoM 02 FIT config (`qcom_qcs6490-iot-r2.0`) applies
`-csi0` (J40) by default. On SoM 02, J40 and J57 stream. The sensors on
J35 and J58 probe but send no frames yet.

| Connector | SoM 01 CSI PHY | SoM 02 CSI PHY | SoM 02 reset GPIO |
|---|---|---|---|
| J40 (CSI0) | 3 | 3 | 105 |
| J57 (CSI1) | 0 | 4 | 116 |
| J35 (CSI2) | 1 | 0 | 78 |
| J58 (CSI3) | 2 | 1 | 20 |

`qcs6490-ar1335.service` sets up the pipeline at boot
(`/usr/sbin/qcs6490-ar1335.sh`), using whichever CSI PHY the applied
overlay connects the sensor to. Stream from the `msm_vfe0_video0` node:

```bash
v4l2-ctl -d $(media-ctl -d /dev/media0 -e msm_vfe0_video0) --stream-mmap
```

#### Streaming with GStreamer over the network

You can also pull a live preview from the AR1335 over the network using
GStreamer and libcamera. This path uses `libcamerasrc`, which configures the
camss media pipeline itself, so it works independently of the
`qcs8550-ar1335.service` V4L2 setup above — no `media-ctl` step is needed.
The board encodes MJPEG frames and streams them over stdout to a decoder
running on your host machine.

> **Note:** libcamera and GStreamer are only included in the
> `qcom-multimedia-image`. This method is not available on the
> `qcom-minimal-image` — use the V4L2 path above there instead.

The board's IP address will vary depending on your network — replace
`192.168.1.207` in the commands below with the address of your board.

Over SSH:

```bash
ssh root@192.168.1.207 \
  "gst-launch-1.0 -q libcamerasrc ! video/x-raw,format=RGBx ! videoconvert ! videoscale ! video/x-raw,width=1280,height=720 ! jpegenc quality=70 ! multipartmux ! fdsink fd=1" \
| gst-launch-1.0 -q fdsrc ! multipartdemux ! jpegdec ! videoconvert ! autovideosink sync=false
```

Or over ADB (see [Android Debug Bridge (ADB)](#android-debug-bridge-adb) for setup):

```bash
adb exec-out \
  "gst-launch-1.0 -q libcamerasrc ! video/x-raw,format=RGBx ! videoconvert ! videoscale ! video/x-raw,width=1280,height=720 ! jpegenc quality=70 ! multipartmux ! fdsink fd=1" \
| gst-launch-1.0 -q fdsrc ! multipartdemux ! jpegdec ! videoconvert ! autovideosink sync=false
```

The `libcamerasrc` pipeline runs on the board, encoding 1280×720 MJPEG frames
and writing them to stdout; the second `gst-launch-1.0` runs on your host,
decoding the stream and displaying it in a window.

#### AR1335 capture format

The AR1335 streams raw Bayer frames straight off the CSI bus (no ISP/CAMX in the open source release), so frames are captured in the sensor's native raw format:

| Property | Value |
|---|---|
| Full resolution | 4208 × 3120 (13 MP) |
| Pixel format | `V4L2_PIX_FMT_SGRBG10P` (FourCC `pgAA`) |
| Bayer pattern | GRBG |
| Bit depth | 10 bits per pixel |
| Packing | MIPI RAW10 — 4 pixels packed into 5 bytes |

Because the frames are raw Bayer, they must be de-mosaiced before they can be viewed as an RGB image. The [`lava/demosaic.py`](lava/demosaic.py) script unpacks the MIPI RAW10 data, applies a bilinear demosaic with gray-world white balance and a percentile contrast stretch, and writes a PNG:

```bash
python3 lava/demosaic.py frame.raw frame.png
```

Pass `--width`, `--height` and `--bpl` to override the sensor defaults, or `--out-size 1920x1080` to downscale the output.

### ADSP Sensors and Audio

The ADSP on the QCS8550 SBC Rev 5 hosts the sensor hub (SSC) and the audio
path. Linux does not drive the sensors directly: `sscrpcd` serves the ADSP its
sensor registry and config files over FastRPC, and clients talk to the sensor
hub over QRTR.

#### Reading the sensors

The board's sensors are the LSM6DSV IMU (accelerometer and gyroscope), the
AK09918C magnetometer and the SHT40 temperature/humidity sensor. Once
`sscrpcd` is running, the Sensor Core service (QMI 400) shows up on the ADSP:

```bash
systemctl status sscrpcd
qrtr-lookup | grep "Sensor Core"
```

Stream a sensor with `see_workhorse`, for example the accelerometer at 50 Hz
for 3 seconds:

```bash
see_workhorse -sensor=accel -sample_rate=50 -duration=3
```

The other sensor types are `gyro`, `mag`, `ambient_temperature` and
`humidity`. With the board lying flat the accelerometer reads about 9.81 m/s²
on Z.

The sensor configs live in `/etc/sensors/config`, and `/vendor/etc/sensors`
links to `/etc/sensors` because the ADSP opens that path. The ADSP registry
reads every file in the config directory, and `/etc/sensors/sns_reg_config`
must name the `soc_id` file, or the board configs are rejected and no sensor
probes.

#### Audio

The TLV320AIC3101 codec is wired to Primary MI2S and driven through the ADSP
(AudioReach). Route MultiMedia1 to the codec and play a test tone on both
channels:

```bash
amixer -c 0 cset name="PRIMARY_MI2S_RX Audio Mixer MultiMedia1" 1
amixer -c 0 cset name="Left DAC Mux" DAC_L1
amixer -c 0 cset name="Right DAC Mux" DAC_R1
amixer -c 0 cset name="Left HP Mixer DACL1 Switch" on
amixer -c 0 cset name="Right HP Mixer DACR1 Switch" on
speaker-test -D hw:0,0 -c 2 -r 48000 -F S16_LE -t sine -f 440 -l 1
```

Capture comes from Primary MI2S TX on `hw:0,2` after
`amixer -c 0 cset name="MultiMedia3 Mixer PRIMARY_MI2S_TX" 1`. Playback and
capture both stream through the ADSP, but audible output has not been checked
yet. `/dev/snd` is root only, so over ADB run `adb root` first.

### Hardware Video Encode and Decode

The Iris VPU provides hardware H.264 and HEVC encode and decode through two
V4L2 memory-to-memory devices:

| Role | Device name | Accepts | Produces |
|---|---|---|---|
| Encoder | `qcom-iris-encoder` | NV12, Q08C | H.264, HEVC |
| Decoder | `qcom-iris-decoder` | H.264, HEVC, VP9, AV1 | NV12, Q08C, P010, Q10C |

#### Finding the video nodes

Use the below script to find the /dev/ video encoder/decoder nodes.

```bash
for v in /sys/bus/platform/devices/aa00000.video-codec/video4linux/*; do
    echo "/dev/$(basename "$v") -> $(cat "$v/name")"
done
```

```
/dev/video17 -> qcom-iris-decoder
/dev/video18 -> qcom-iris-encoder
```

The examples below use `$ENC` and `$DEC`:

```bash
cd /sys/bus/platform/devices/aa00000.video-codec/video4linux
ENC=/dev/$(grep -l encoder */name | cut -d/ -f1)
DEC=/dev/$(grep -l decoder */name | cut -d/ -f1)
```

GStreamer finds the nodes by itself, so the pipelines below need no device
path. It exposes them as `v4l2h264enc` / `v4l2h264dec`, plus the `h265`
equivalents. These elements are only registered if the VPU had probed when the
plugin registry was last built, so clear the cache after a kernel or firmware
change:

```bash
rm -rf ~/.cache/gstreamer-1.0
```

#### Encoding

Encode 60 frames of 1080p test pattern:

```bash
gst-launch-1.0 -q videotestsrc num-buffers=60 ! \
  video/x-raw,format=NV12,width=1920,height=1080,framerate=30/1,colorimetry=bt709 ! \
  v4l2h264enc ! h264parse ! filesink location=/tmp/out.h264
```

`colorimetry=bt709` is required. Without it the encoder writes a VUI the
hardware decoder rejects, and decoding the result fails to negotiate.

Encoder controls (bitrate, GOP size, QP limits) are listed by
`v4l2-ctl -d "$ENC" --list-ctrls` and set with:

```bash
v4l2h264enc extra-controls="controls,video_bitrate=8000000,video_gop_size=30"
```

#### Decoding

Decode the stream back to JPEG stills:

```bash
mkdir -p /tmp/frames
gst-launch-1.0 -q filesrc location=/tmp/out.h264 ! h264parse ! v4l2h264dec ! \
  videoconvert ! jpegenc ! multifilesink location=/tmp/frames/f%03d.jpg
```

### Onboard WiFi

The onboard WiFi (NXP [IW416](https://www.nxp.com/products/IW416), `mlan0`) is managed by systemd services, so it is configured once and connects automatically on every boot. No manual `ip link` / `udhcpc` steps are required.

On the QCS8550 SBC Rev 5 and the QCS6490 SBC the onboard WiFi is an NXP IW610
(Murata LBES0ZZ2LL), driven by NXP's `moal` driver with firmware from
`nxp-imx/imx-firmware`. It also registers as `mlan0`, so the same steps apply.

All commands below run on the target board.

#### 1. Configure the network credentials

Create the wpa_supplicant configuration directory and header:

```bash
mkdir -p /etc/wpa_supplicant
nano /etc/wpa_supplicant/wpa_supplicant-nl80211-mlan0.conf
```

Paste in the following (change the country code if not located in the UK):

```
ctrl_interface=/var/run/wpa_supplicant
ctrl_interface_group=0
update_config=1
country=GB
```

Save and exit, then append the network credentials. Replace `NETWORK_NAME` and `NETWORK_PASSWORD` with your network's details — this stores a derived hash rather than the plaintext password:

```bash
wpa_passphrase 'NETWORK_NAME' 'NETWORK_PASSWORD' >> /etc/wpa_supplicant/wpa_supplicant-nl80211-mlan0.conf
```

#### 2. Enable DHCP on the WiFi interface

Create a systemd-networkd configuration that manages any WiFi station interface:

```bash
nano /etc/systemd/network/80-wifi-station.network
```

With the following content:

```ini
[Match]
Type=wlan
WLANInterfaceType=station

[Network]
DHCP=yes
```

#### 3. Enable the WiFi service

```bash
systemctl enable --now wpa_supplicant-nl80211@mlan0
systemctl restart systemd-networkd
```

From now on this happens automatically at every boot.

#### 4. Verify the connection

```bash
networkctl status mlan0
```

Should show:

```
3: mlan0
Link File: /usr/lib/systemd/network/99-default.link
Network File: /etc/systemd/network/80-wifi-station.network
State: routable (configured)
Online state: online
```

### PCIe Switch — LAN7430 and M.2 Key-B

The on-board PCIe switch connects PCIe1 to **one** of two downstream paths
depending on the state of GPIO16:

| GPIO16 | Path |
|--------|------|
| Low (default) | Microchip LAN7430 GbE PHY → RJ45 port (J55) |
| High | M.2 Key-B slot (J46) |

The path is selected by the **`qcs8550-imdt-sbc-pcie-keyb`** device tree overlay,
which drives GPIO16 high to route PCIe1 to the Key-B slot; without it GPIO16 stays
low and PCIe1 goes to the LAN7430 GbE PHY.

Overlays are baked into the FIT image at build time and applied by UEFI — the old
U-Boot `fw_setenv overlays` runtime switching no longer exists (the board boots
systemd-boot / UEFI, not U-Boot). Key-B is therefore a build-time choice: add
`qcs8550-imdt-sbc-pcie-keyb` to the applied overlays as described in
[Device Tree Overlays](#device-tree-overlays) (put its `.dtbo` in
`KERNEL_DEVICETREE` and append its stem to the `FIT_DTB_COMPATIBLE[imdt_qcs8550-sbc]`
line), then rebuild and reflash. The Key-B and GbE paths are mutually exclusive.

After flashing, insert an M.2 Key-B card and verify enumeration:

```bash
adb shell lspci
# Expect: 0001:01:00.0 ... <your Key-B device>
# Expect: no Microchip LAN7430 (1055:7430) entry
```

> **Note:** The LAN7430 Ethernet interface (`eth1`) is absent in Key-B mode. Use
> Wi-Fi or a USB Ethernet adapter for network access.

### USB Type-C Role Detection and DisplayPort Alt Mode

On Rev 5 and newer QCS8550 SBCs, the onboard CYPD6125 Type-C controller handles
role, orientation and DisplayPort Alt Mode detection. It is enabled by the
`qcs8550-imdt-sbc-cypd6125` device tree overlay, which the UEFI firmware applies automatically
when a rev5 CDT is detected.
With the rev5 CDT flashed, connect a USB-C hub for example [this UGREEN hub](https://uk.ugreen.com/products/75244)
has been tested and proven to work.
## OS Updates

Rootfs updates are managed by [OSTree](https://ostreedev.github.io/ostree/). The
board runs a single filesystem (`otaroot`) holding `/ostree/repo` and the
hard-linked deployments, and an update stages a **new deployment** beside the
running one — there is no second rootfs partition to write. Each deployment gets
its own systemd-boot entry, and rollback is automatic: a deployment that fails to
boot exhausts its Boot Loader Spec boot counter and systemd-boot falls back to the
previous one. The `imdt-ostree-bless` service clears that counter once the new
deployment has booted successfully.

### Performing an update

The ADB daemon runs unprivileged by default, so first restart it as root:

```bash
adb root
```

Images ship the `ostree-imdt-update` helper, which pulls the latest commit from
the configured remote and stages it as a new deployment:

```bash
adb shell ostree-imdt-update
adb reboot
```

The remote and branch are baked in at build time by the `ostree-imdt-update`
recipe (`OSTREE_UPDATE_URL`, `OSTREE_UPDATE_REMOTE` and `OSTREE_BRANCHNAME`,
defaulting to the machine name); on the board they live in
`/etc/default/ostree-imdt-update` and `/etc/ostree/remotes.d/<remote>.conf`.

To deploy a locally built commit without an update server, push the build's
self-contained archive repo (`<image>-<machine>.rootfs.ostreecommit.tar.xz`) to
the board and pull from it — this copies only the objects the board is missing:

```bash
adb shell "mkdir -p /var/ota/repo"
adb push qcom-minimal-image-imdt-8550-sbc.rootfs.ostreecommit.tar.xz /var/ota/
adb shell "tar -C /var/ota/repo -xJf /var/ota/*.ostreecommit.tar.xz && rm -f /var/ota/*.tar.xz"
adb shell "ostree pull-local --repo=/ostree/repo /var/ota/repo imdt-8550-sbc && rm -rf /var/ota"
adb shell "ostree admin deploy imdt-8550-sbc"
adb reboot
```

`ostree admin status` lists the deployments, marks the running one and names the
OS to pass as `--os=` if the board carries more than one. `ostree admin cleanup`
reclaims superseded deployments, which is worth running before a pull if the
rootfs is tight on space.

### Unlocking the deployment root

OSTree marks each deployment's root directory immutable, so creating anything
directly at `/` (as the LAVA ssh jobs do) needs `adb shell "chattr -i /"` first —
per deployment, and `/usr` stays read-only regardless.

## Appendix

### 1.1. Connectors - Top Side

![Connectors - top side](docs/connectors-top.png)

| #  | Functionality             | Silk name |
|----|---------------------------|-----------|
| 1  | DEBUG                     | J19       |
| 2  | Display                   | J41       |
| 3  | Auxiliary                 | J52       |
| 4  | PSM (Power supply Module) | J1        |
| 5  | Power In - USB-PD         | J30       |
| 6  | Power In - DC Jack        | P1        |
| 7  | Fan                       | J44       |
| 8  | Micro SD card             | J43       |
| 9  | USB BOOT Button           | SW2       |
| 10 | USB 3.0 C-Type            | J12       |
| 11 | 3.5mm Audio Jack          | J11       |
| 12 | RS-232                    | J9        |
| 13 | Ethernet                  | J55       |
| 14 | u.FL BLE antenna          | J42       |
| 15 | Reset Button              | SW3       |

### 1.2. Connectors - Bottom Side

![Connectors - bottom side](docs/connectors-bottom.png)

| #  | Functionality   | Silk name |
|----|-----------------|-----------|
| 16 | M.2 Key-E       | J45       |
| 17 | M.2 Key-B       | J46       |
| 18 | CSI 3 connector | J58       |
| 19 | CSI 2 connector | J35       |
| 20 | CSI 7 connector | J62       |
| 21 | CSI 5 connector | J60       |
| 22 | CSI 0 connector | J40       |
| 23 | CSI 1 connector | J57       |
| 24 | CSI 4 connector | J59       |
| 25 | CSI 6 connector | J61       |
| 26 | Nano SIM card   | J47       |

---

Copyright © 2026 IMD Technologies
