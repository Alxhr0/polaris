#!/usr/bin/env nu

source ../common/live.nu
source ../common/package.nu

x gtk-update-icon-cache

# Remove SSH keys
for key in (glob "/etc/ssh/{*_key,*.pub}") {
    x rm -v $key
}

for item in (glob "/tmp/*") {
    do -i { ^rm -rf $item }
}


