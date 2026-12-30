#!/usr/bin/env nu

source ../common/live.nu
source ../common/package.nu

# Sync repos again in case a mirror sync is in progress
pkgup

x wget https://mega.nz/linux/repo/Debian_13/amd64/megasync-Debian_13_amd64.deb -P /tmp
x wget https://mega.nz/linux/repo/Debian_13/amd64/dolphin-megasync-Debian_13_amd64.deb -P /tmp

let PACKAGES = [
    pika-kde-desktop
    dolphin
    konsole
    kate
    gwenview
    okular
    sddm
    sddm-theme-breeze
    #plasma-login-manager
    plasma-workspace-wallpapers
    akonadi-backend-mysql
    kdepim-runtime
    kdepim-addons
    merkuro
    ark
    plasma-widgets-addons
    kde-config-tablet
    libnotify-bin
    /tmp/megasync-Debian_13_amd64.deb
    /tmp/dolphin-megasync-Debian_13_amd64.deb
    vulkan-tools
    aha
    wayland-utils
    libdisplay-info-bin
    clinfo
    mesa-utils
]

pkgin $PACKAGES

pacget [kf6-servicemenus-imagetools deepinv20-white-cursors-git]

let REMOVE_PACKAGES = [
    konqueror
    kfind
    kwrite
    filelight
    kgpg
    gucharmap
    mpv
    krdc
    xterm
    otter-*
    chromium
]

pkgrm $REMOVE_PACKAGES

x systemctl enable sddm
