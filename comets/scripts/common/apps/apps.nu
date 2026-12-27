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
    qemu-system
    floorp
    $"/tmp/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb"
    ghostty

]

pkgin $PACKAGES

x systemctl enable libvirtd

# Pacstall

x echo "Installing Pacstall."

x bash -c 'echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"'
x pacstall -A "https://codeberg.org/Alxhr0/comet"

let PACSTALL_PKGS = [
    hourglass
    hyfetch
]

pacget $PACSTALL_PKGS