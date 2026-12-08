armv7-eabihf--glibc--stable-2026.08-1

This is a toolchain provided by the https://toolchains.bootlin.com/
service. This toolchain was built using Buildroot.

The complete source code for all components of the toolchain can be
found at http://toolchains.bootlin.com/downloads/releases/sources/.

The complete license text of all components of the toolchain can be
found at http://toolchains.bootlin.com/downloads/releases/licenses/.

This toolchain is based on:

    gcc                  version     15.3.0
    binutils             version     2.45.1
    gdb                  version       16.3
    glibc                version 2.44-36-g2d5421ffca8893534d5e02ad38c28acd8e778fa3

For those who would like to reproduce the toolchain, you can just
follow these steps:

    git clone https://github.com/bootlin/buildroot-toolchains.git buildroot
    cd buildroot
    git checkout toolchains.bootlin.com-2026.08-1

    curl https://toolchains.bootlin.com/downloads/releases/toolchains/armv7-eabihf/build_fragments/armv7-eabihf--glibc--stable-2026.08-1.defconfig > .config
    make olddefconfig
    make
    make sdk
