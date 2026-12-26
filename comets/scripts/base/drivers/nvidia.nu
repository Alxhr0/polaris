#!/usr/bin/env nu

source ../../assets/live.nu
source ../../assets/package.nu


let NVIDIA = [
    pika-nvidia-open-driver
]

pkgin $NVIDIA
