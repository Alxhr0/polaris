#!/usr/bin/env nu

source ../common/live.nu
source ../common/package.nu

let CORE_PKGS = [
    pika-baseos
    btrfs-progs
    bubblewrap
    dosfstools
    e2fsprogs
    fdisk
    libnss-resolve
    libnss-myhostname
    openssh-server
    skopeo
    podman
    systemd
    systemd-boot*
    systemd-resolved
    xfsprogs
    libostree-dev
    network-manager
    network-manager-tui
    snapd
    flatpak
    jq
    yq
    ostree
    locales-all
    locales
    vim
    curl
    gpg
    kmscon
    just
    dialog
    plymouth
    plymouth-theme-pika
    xz-utils
    spdx-licenses
]

pkgin $CORE_PKGS

x sed -i 's/pika-bgrt/spinner/g' /etc/plymouth/plymouthd.conf

# Pacstall

x echo "Installing Pacstall."

x bash -c 'echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"'
x pacstall -A "https://codeberg.org/Alxhr0/comet"


# let REMOVE_PKGS = [
#     pikaboot
#     pika-undo
#     refind
# ]

# pkgrm $REMOVE_PKGS