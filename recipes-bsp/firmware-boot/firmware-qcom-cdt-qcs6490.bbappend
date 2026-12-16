# IMDT SoM 02 CDT: cdt_core_kit with major version 2 (byte 0x14), so
# UEFI adds the r2.0 token and boots the SoM 02 FIT config.
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI += "file://cdt_imdt_6490_som2.bin"
