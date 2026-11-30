# Add support for the onsemi AR1335 sensor (CSI0) used on the IMDT QCS8550 SBC.

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
    file://0001-libcamera-Add-support-for-the-onsemi-AR1335-sensor.patch \
    file://0002-ipa-simple-Add-AR1335-tuning-file.patch \
    file://0003-software_isp-swstats_cpu-Measure-the-focus-on-every-.patch \
    file://0004-pipeline-simple-Pass-the-focus-lens-to-the-software-.patch \
    file://0005-ipa-simple-Add-a-contrast-autofocus-algorithm.patch \
"
# Add python support so that gstshark can be used
PACKAGECONFIG:append:qcom-distro = " python"
