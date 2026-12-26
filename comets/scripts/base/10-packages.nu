#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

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
]

pkgin $CORE_PKGS

x sed -i 's/pika-bgrt/spinner/g' /etc/plymouth/plymouthd.conf

let PKGS = [
    fastfetch
    eza
    bat
    btop
    htop
    wget
    distrobox
    zoxide
    fd-find
]

pkgin $PKGS

let REMOVE_PKGS = [
    pikaboot
    pika-undo
    refind
]

x echo "Installing Pacstall."

x bash -c 'echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"'
x pacstall -A "https://github.com/alxhr0/aurora"

DEBIAN_FRONTEND=noninteractive x pacstall --quiet --nosandbox --disable-prompts -I hourglass hyfetch
