FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:x570d4u = " file://00-forward-format.conf"

do_install:append:x570d4u() {
    install -m 0644 -D "${UNPACKDIR}/00-forward-format.conf" \
        "${D}${sysconfdir}/rsyslog.d/00-forward-format.conf"
}
