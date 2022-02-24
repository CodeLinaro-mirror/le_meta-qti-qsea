do_package_qa[noexec] = "1"
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://gstd \
            file://gstd.service \
"

do_install_append() {
        rm -rf ${D}${sysconfdir}/default/gstd
        install -d ${D}${sysconfdir}/default
        install -m 0644 ${WORKDIR}/gstd ${D}${sysconfdir}/default/gstd

        install -d ${D}${systemd_system_unitdir}
        rm -f ${D}${systemd_system_unitdir}/gstd.service
        install -m 0644 ${WORKDIR}/gstd.service ${D}${systemd_system_unitdir}/gstd.service
}

FILES_${PN} += " \
                ${sysconfdir} \
                ${systemd_system_unitdir} \
               "

