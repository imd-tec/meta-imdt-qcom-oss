SRC_URI = "git://github.com/imd-tec/imdt-qcom-ptool.git;branch=main;protocol=https"
# Single otaroot rootfs, FIT (dtb.bin) + CDT (cdt.bin) flashed from the layout,
# and the qcs6490-imdt-sbc UFS layout.
SRCREV = "f0ebb542f01a88f55758fbfd9ad8ee5ba7fe8499"

# The IMDT ptool fork writes to platforms/, upstream do_deploy reads platforms/out
do_compile:append() {
    ln -sfn . ${S}/platforms/out
}
