#!/usr/bin/env nu

source ../../common/live.nu
source ../../common/package.nu

x install -m 0755 -d /etc/apt/keyrings
x curl -fsSL https://edward.tarxz.zip/gems/repo.gpg | gpg --dearmor -o /etc/apt/keyrings/gems.gpg
x echo "deb [signed-by=/etc/apt/keyrings/gems.gpg arch=amd64] https://edward.tarxz.zip/gems sid main" | ^tee /etc/apt/sources.list.d/gems.list

pkgup

pkgin [ bootc ]