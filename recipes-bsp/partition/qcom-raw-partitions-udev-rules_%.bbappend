# dtb holds the vfat FIT partition mounted at /mnt/dtb, so let udev probe it
do_install:append() {
    sed -i '/^ENV{PARTNAME}=="dtb", /d' \
        ${D}${nonarch_libdir}/udev/rules.d/55-qcom-raw-partitions-noblkid.rules
}
