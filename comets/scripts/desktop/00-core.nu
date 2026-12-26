#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

# Sync repos again in case a mirror sync is in progress
pkgup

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
]

pkgin $PACKAGES

#DEBIAN_FRONTEND=noninteractive x pacstall --quiet --nosandbox --disable-prompts -I kf6-servicemenus-imagetools deepinv20-white-cursors-git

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
    build-essential
    otter-*
    chromium
]

pkgrm $REMOVE_PACKAGES

x systemctl enable sddm
