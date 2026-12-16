FILESEXTRAPATHS:prepend := "${THISDIR}/linux-qcom-next:"

# We have a mix of patches that are in the process of upstreamed
# and patches that are WiP.
#
# Patches that are being upstreamed have to be dropped once the kernel that meta-qcom
# pins gains them, or do_patch fails. We track meta-qcom master, so its kernel SRCREV bumps
# arrive without any change here. The signature in the do_patch log is unmistakable:
#   Hunk #1 FAILED ... / Patch <name> can be reverse-applied
# "can be reverse-applied" means the change is already in the tree -- remove the patch
# rather than trying to rebase it.
SRC_URI:append = " \
    file://0001-arm64-dts-qcom-sm8550-add-SDHC4-controller-node.patch \
    file://0003-arm64-dts-qcom-qcs8550-imdt-sbc-Add-the-IMDT-board-per.patch \
    file://0004-arm64-dts-qcom-qcs8550-imdt-sbc-Add-DSI-display-over.patch \
    file://0005-dt-bindings-media-i2c-Add-ON-Semiconductor-AR1335-se.patch \
    file://0006-media-i2c-ar1335-Add-ON-Semiconductor-AR1335-camera-.patch \
    file://0007-arm64-dts-qcom-qcs8550-imdt-sbc-Split-AR1335-CSI0-in.patch \
    file://0008-arm64-dts-qcom-qcs8550-imdt-sbc-Add-PCIe-switch-Key-.patch \
    file://0010-qcs8550-imdt-sbc-display-Enable-backlight-improve-po.patch \
    file://0011-arm64-dts-qcom-Add-support-for-the-IMDT-QCS6490-SBC-.patch \
    file://0012-arm64-dts-qcom-qcs6490-imdt-sbc-detach-eMMC-inline-c.patch \
    file://0013-arm64-dts-qcom-qcs8550-imdt-som-Drop-LPM-mode-in-vre.patch \
    file://0014-drivers-usb-typec-Add-CYPD-patches-and-qcs8550-DTS-o.patch \
    file://0015-drivers-usb-typec-ucsi-Fix-for-cold-boot-typec-mux-n.patch \
    file://0016-arm64-dts-qcom-qcs8550-imdt-sbc-Enable-DisplayPort.patch \
    file://0017-drivers-usb-typec-ucsi-ccg-Register-a-DP-HPD-bridge-.patch \
    file://0018-arm64-dts-qcom-qcs8550-imdt-sbc-Stop-the-display-ove.patch \
    file://0019-misc-fastrpc-retry-INIT_CREATE-on-transient-DSP-tear.patch \
    file://0020-arm64-dts-qcom-qcs6490-imdt-sbc-Describe-the-CYPD612.patch \
    file://0021-arm64-dts-qcom-qcs6490-imdt-sbc-Add-AR1335-CSI2-came.patch \
    file://0022-arm64-dts-qcom-qcs6490-imdt-sbc-Add-AR1335-overlays-.patch \
    file://0023-arm64-dts-qcom-qcs6490-imdt-sbc-Drive-SM_RESOUT_N_1P.patch \
    file://0024-arm64-dts-qcom-qcs6490-imdt-sbc-Keep-L18B-on.patch \
    file://0025-arm64-dts-qcom-qcs8550-imdt-sbc-Drive-SM_RESOUT_N_1P.patch \
    file://0026-arm64-dts-qcom-qcs6490-imdt-sbc-Add-display-overlay.patch \
    file://0027-arm64-dts-qcom-qcs6490-imdt-sbc-Add-DSI-to-HDMI-adap.patch \
    file://0028-power-sequencing-pcie-m2-Drive-the-Key-E-SDIO_RESET-.patch \
    file://0029-power-sequencing-pcie-m2-Deassert-W_DISABLE2-without.patch \
    file://0030-arm64-dts-qcom-qcs6490-imdt-sbc-Describe-the-M.2-Key.patch \
    file://0031-arm64-dts-qcom-qcs8550-imdt-sbc-Add-LT9611UXD-DSI-to.patch \
    file://0032-drm-msm-dsi-Restore-the-bonded-mode-PLL-init.patch \
    file://0033-drm-bridge-lt9611c-Select-the-dual-port-mode-for-dua.patch \
    file://0034-drm-bridge-lt9611c-Reject-non-CEA-modes-above-300-MH.patch \
    file://0035-arm64-dts-qcom-qcs8550-imdt-sbc-Add-ADSP-FastRPC-rem.patch \
    file://0036-ASoC-tlv320aic3x-Use-the-MCLK-from-the-clocks-proper.patch \
    file://0037-arm64-dts-qcom-qcs8550-imdt-sbc-Add-the-audio-sound-.patch \
    file://0038-arm64-dts-qcom-qcs6490-imdt-sbc-Add-LT9611UXD-DSI-to.patch \
    file://0039-arm64-dts-qcom-qcs6490-imdt-som-Enable-the-PMIC-RTC.patch \
    file://0040-drm-bridge-lt9611c-Support-a-single-DSI-host.patch \
    file://0041-arm64-dts-qcom-qcs8550-imdt-sbc-Add-AR1335-overlays-.patch \
    file://0042-arm64-dts-qcom-qcs8550-imdt-sbc-Add-AR1335-overlays-.patch \
    file://0043-arm64-dts-qcom-qcs8550-imdt-sbc-Add-AR1335-focus-act.patch \
    file://0044-arm64-dts-qcom-qcs8550-imdt-sbc-Add-single-port-LT96.patch \
    file://0045-drm-msm-dsi-phy-Bias-the-7nm-PLL-to-read-its-output-.patch \
    file://0046-arm64-dts-qcom-qcs8550-imdt-sbc-Reserve-a-512-MiB-CM.patch \
    file://0047-arm64-dts-qcom-qcs6490-imdt-sbc-Describe-the-audio-c.patch \
    file://0048-arm64-dts-qcom-qcs6490-imdt-sbc-Enable-DisplayPort-o.patch \
    file://0049-arm64-dts-qcom-qcs6490-imdt-som-Describe-the-UFS-of-.patch \
    file://0050-arm64-dts-qcom-qcs6490-imdt-sbc-Add-AR1335-overlays-.patch \
    file://configs/imdt.cfg \
    file://configs/ubuntu-support.cfg \
"

# Not every patch carries an Upstream-Status tag yet.
ERROR_QA:remove = "patch-status"

# Compile DTBs with -@ so __symbols__ are emitted and overlays
# can be applied at runtime (fdt apply / fdtoverlay / configfs).
EXTRA_OEMAKE:append = " DTC_FLAGS=-@"

# FIT /configurations entries for qclinuxfitImage (multi-dtb boot flow).
# dtb-fit-image.bbclass is pulled in via inherit_defer, so it (and the
# fit-dtb-compatible*.inc it requires) parses after this bbappend — setting
# FIT_DTB_COMPATIBLE flags directly here gets clobbered for keys meta-qcom's
# inc also defines. Instead point the class at our own inc, which requires
# meta-qcom's and then overrides on top.
LINUX_QCOM_FIT_DTB_COMPATIBLE = "conf/machine/include/imdt-fit-dtb-compatible.inc"
