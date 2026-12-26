#!/usr/bin/env bash

set -xeuo pipefail

apt update

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y nushell