#!/usr/bin/env nu

source ../../assets/package.nu
source ../../assets/live.nu

let PKGS = [
    kmod
    kernel-pika-nvidia
    firmware-linux-free
    firmware-misc-nonfree
    firmware-amd-graphics
    firmware-realtek
    firmware-iwlwifi
    firmware-atheros
    dracut
    intel-microcode
    amd64-microcode
]

pkgin $PKGS

let kernel_version = (ls /usr/lib/modules | get 0 | get name | str replace "/usr/lib/modules/" "" | str replace "-pikaos" "")

x ^mkdir -pv $"/usr/lib/modules/($kernel_version)-pikaos"
x ^cp -v $"/boot/vmlinuz-($kernel_version)-pikaos" $"/usr/lib/modules/($kernel_version)-pikaos/vmlinuz"

pkgclean
