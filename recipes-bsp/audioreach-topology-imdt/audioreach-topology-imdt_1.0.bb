SUMMARY = "AudioReach topologies for the IMDT QCS8550 and QCS6490 SBCs"
DESCRIPTION = "AudioReach topologies for the TLV320AIC3101 codec on Primary \
MI2S. Each binary is built from its .m4 with linux-msm/audioreach-topology \
d6bb205: m4 -I <audioreach-topology> <board>.m4 > <board>.conf && \
alsatplg -c <board>.conf -o <board>-tplg.bin. The QCS8550 one has no \
DisplayPort backend yet, so DP0 audio needs a rebuild."
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/BSD-3-Clause;md5=550794465ba0ec5312d6919e203a55f9"

SRC_URI = " \
    file://QCS8550-IMDT-SBC.m4 \
    file://QCS8550-IMDT-SBC-tplg.bin \
    file://QCS6490-IMDT-SBC.m4 \
    file://QCS6490-IMDT-SBC-tplg.bin \
"

S = "${UNPACKDIR}"

inherit allarch

do_install() {
    install -d ${D}${nonarch_base_libdir}/firmware/qcom/sm8550
    install -m 0644 ${S}/QCS8550-IMDT-SBC-tplg.bin ${D}${nonarch_base_libdir}/firmware/qcom/sm8550/
    install -d ${D}${nonarch_base_libdir}/firmware/qcom/qcs6490
    install -m 0644 ${S}/QCS6490-IMDT-SBC-tplg.bin ${D}${nonarch_base_libdir}/firmware/qcom/qcs6490/
}

FILES:${PN} = " \
    ${nonarch_base_libdir}/firmware/qcom/sm8550/QCS8550-IMDT-SBC-tplg.bin \
    ${nonarch_base_libdir}/firmware/qcom/qcs6490/QCS6490-IMDT-SBC-tplg.bin \
"
