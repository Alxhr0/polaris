#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

let VESKTOP_LATEST_VERSION = resolve_latest_version "Vencord/Vesktop" | str replace "v" ""

x wget $"https://github.com/Vencord/Vesktop/releases/download/v($VESKTOP_LATEST_VERSION)/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb" -P /tmp
x wget https://mega.nz/linux/repo/Debian_13/amd64/megasync-Debian_13_amd64.deb -P /tmp
x wget https://mega.nz/linux/repo/Debian_13/amd64/dolphin-megasync-Debian_13_amd64.deb -P /tmp

let PACKAGES = [
    steam
    virt-manager
    qemu-system
    floorp
    $"/tmp/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb"
    ghostty
    /tmp/megasync-Debian_13_amd64.deb
    /tmp/dolphin-megasync-Debian_13_amd64.deb
]

pkgin $PACKAGES

x systemctl enable libvirtd
