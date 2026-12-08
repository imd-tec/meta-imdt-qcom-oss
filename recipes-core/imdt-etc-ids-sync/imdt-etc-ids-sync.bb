SUMMARY = "Keep /etc account IDs in line with the OSTree deployment"
DESCRIPTION = "OSTree keeps a locally modified /etc/passwd, group, shadow or \
gshadow on every deploy, and the images allocate system IDs dynamically. An \
early boot service gives the users and groups the image ships the image's IDs \
again, keeping local users, groups, memberships and passwords."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://imdt-etc-ids-sync \
    file://imdt-etc-ids-sync.service \
"

S = "${UNPACKDIR}"

inherit allarch systemd

SYSTEMD_SERVICE:${PN} = "imdt-etc-ids-sync.service"

do_install() {
    install -D -m 0755 ${UNPACKDIR}/imdt-etc-ids-sync ${D}${sbindir}/imdt-etc-ids-sync
    install -D -m 0644 ${UNPACKDIR}/imdt-etc-ids-sync.service \
        ${D}${systemd_system_unitdir}/imdt-etc-ids-sync.service
    sed -i 's|@SBINDIR@|${sbindir}|g' ${D}${systemd_system_unitdir}/imdt-etc-ids-sync.service
}

FILES:${PN} = " \
    ${sbindir}/imdt-etc-ids-sync \
    ${systemd_system_unitdir}/imdt-etc-ids-sync.service \
"

# Needs only awk, cmp, stat, chmod and mv, which busybox or coreutils provide
