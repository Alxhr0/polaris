#!/usr/bin/env nu

source ../live.nu
source ../package.nu

let VESKTOP_LATEST_VERSION = resolve_latest_version "Vencord/Vesktop" | str replace "v" ""

x wget $"https://github.com/Vencord/Vesktop/releases/download/v($VESKTOP_LATEST_VERSION)/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb" -P /tmp


let PACKAGES = [
    solaar
    openrgb
    steam
    virt-manager
    libvirt-daemon-driver-qemu
    libvirt-daemon-system
    qemu-system
    floorp
    $"/tmp/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb"
    ghostty

]

pkgin $PACKAGES

x systemctl enable libvirtd

let PACSTALL_PKGS = [
    hourglass
    hyfetch
]

pacget $PACSTALL_PKGS