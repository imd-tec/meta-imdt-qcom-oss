SRC_URI = "git://github.com/imd-tec/imdt-qcom-ptool.git;branch=qcs6490-imdt-sbc-ufs;protocol=https"
# Single otaroot rootfs, FIT (dtb.bin) + CDT (cdt.bin) flashed from the layout,
# and the qcs6490-imdt-sbc UFS layout.
SRCREV = "edf27813bddfaeafce0924ec55d2be2c50b2f6cb"

# The IMDT ptool fork writes to platforms/, upstream do_deploy reads platforms/out
do_compile:append() {
    ln -sfn . ${S}/platforms/out
}
