FILESEXTRAPATHS:prepend := "${THISDIR}/bmcweb:"

SRC_URI += "file://0001-host-interface-tls.patch \
            file://0002-host-interface-uploads.patch \
            file://0003-log-bios-redfish.patch \
            file://0004-expose-host-power-on-hours.patch"
