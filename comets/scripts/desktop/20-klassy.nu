
source ../assets/live.nu
source ../assets/package.nu

pkgup

let DEPS = [
    git
    build-essential 
    cmake 
    extra-cmake-modules
    qt6-base-dev 
    qt6-declarative-dev 
    qt6-svg-dev
    libkf6colorscheme-dev
    libkf6config-dev
    libkf6coreaddons-dev
    libkf6guiaddons-dev
    libkf6i18n-dev
    libkf6iconthemes-dev
    libkf6kcmutils-dev
    libkf6widgetsaddons-dev
    libkf6windowsystem-dev
    libkirigami-dev
    libkdecorations3-dev
]

pkgin $DEPS 


x git clone --depth 1 https://github.com/paulmcauley/klassy /tmp/klassy
x cmake -S /tmp/klassy -B /build -DCMAKE_INSTALL_PREFIX=/usr -DBUILD_TESTING=OFF -DBUILD_QT5=OFF \
x cmake --build /build -j$"(nproc)"
DESTDIR=/out x cmake --install /build