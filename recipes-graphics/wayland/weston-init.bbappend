FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " file://wait-for-drm.conf"

do_install:append() {
    install -D -m 0644 ${UNPACKDIR}/wait-for-drm.conf \
        ${D}${systemd_system_unitdir}/weston.service.d/wait-for-drm.conf
}

FILES:${PN} += "${systemd_system_unitdir}/weston.service.d/wait-for-drm.conf"

# Apply sysusers.d's "m weston network" at build time, so first boot leaves /etc/group as shipped
GROUPADD_PARAM:${PN}:append = "; --system network"
USERMOD_PARAM:${PN} = "--append --groups network ${WESTON_USER}"
