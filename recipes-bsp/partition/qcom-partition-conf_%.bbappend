SRC_URI = "git://github.com/imd-tec/imdt-qcom-ptool.git;branch=main;protocol=https"
# Single otaroot rootfs, FIT (dtb.bin) + CDT (cdt.bin) flashed from the layout.
SRCREV = "58e95dc841f6c3854fe9ea30f394442b6e927715"

# The IMDT ptool fork writes to platforms/, upstream do_deploy reads platforms/out
do_compile:append() {
    ln -sfn . ${S}/platforms/out
}
