do_install:append:x570d4u() {
    if ! grep -Fxq /etc/rsyslog.d/server.conf "${D}/whitelist"; then
        printf '%s\n' /etc/rsyslog.d/server.conf >> "${D}/whitelist"
    fi
}
