#!/usr/bin/env nu

source ../../common/live.nu
source ../../common/package.nu


let NVIDIA = [
    pika-nvidia-open-driver
]

pkgin $NVIDIA
