#!/usr/bin/env bash
set -eE o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UBOOT_DIR="$SCRIPT_DIR/u-boot"
TOOLCHAIN_BIN="$SCRIPT_DIR/../../aarch64--glibc--stable-2026.08-1/bin"
LOG_FILE="$SCRIPT_DIR/build.log"

QEMU_VER="11.0.3"
QEMU_TAR="qemu-${QEMU_VER}.tar.xz"
QEMU_URL="https://download.qemu.org/${QEMU_TAR}"
QEMU_PREFIX="/tmp/qemu-out"
QEMU_BUILD_ROOT="/tmp/qemu-src"

# Redirect all stdout and stderr across the entire script to append to build.log
exec > >(tee -a "$LOG_FILE") 2>&1

printf '\n========================================\n'
printf 'Run started: %s\n' "$(date '+%Y-%m-%d %H:%M:%S')"
printf '========================================\n'

#  Log every command and its expanded arguments before execution
set -x

# 1. Install required host development packages
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
    build-essential \
    git \
    autoconf \
    automake \
    libtool-bin \
    pkg-config \
    bison \
    flex \
    texinfo \
    help2man \
    gawk \
    unzip \
    gettext \
    rsync \
    python3 \
    python3-venv \
    libncurses-dev \
    device-tree-compiler \
    qemu-user \
    gdb \
    valgrind \
    ddd \
    minicom \
    net-tools \
    libssl-dev \
    libgnutls28-dev \
    uuid-dev \
    ca-certificates \
    curl \
    wget \
    xz-utils \
    ninja-build \
    libglib2.0-dev \
    libpixman-1-dev \
    libslirp-dev \
    libfdt-dev \
    zlib1g-dev

# 2. Download, configure, build, and install QEMU 11.0.3 (only if not already installed)
if [ ! -x "$QEMU_PREFIX/bin/qemu-system-aarch64" ]; then
    mkdir -p "$QEMU_BUILD_ROOT"
    cd "$QEMU_BUILD_ROOT"
    wget -c "$QEMU_URL"
    rm -rf "qemu-${QEMU_VER}"
    tar -xf "$QEMU_TAR"
    cd "qemu-${QEMU_VER}"
    mkdir -p build && cd build
    ../configure \
        --prefix="$QEMU_PREFIX" \
        --target-list=aarch64-softmmu \
        --disable-docs \
        --disable-gtk \
        --disable-sdl
    make -j"$(nproc)"
    make install
fi

export PATH="$TOOLCHAIN_BIN:$PATH"
export CROSS_COMPILE=aarch64-linux-
export ARCH=arm64

# 3. Build U-Boot for Raspberry Pi 4
cd "$UBOOT_DIR"
"${CROSS_COMPILE}gcc" --version
    rm -rf build &&
    make O=build distclean &&	
    make O=build rpi_4_defconfig &&
    make O=build -j $(nproc)

# 4. Return to workspace root ($SCRIPT_DIR) to prepare boot artifacts
cd "$SCRIPT_DIR"

cat > config.txt << 'EOF'
enable_uart=1
kernel=u-boot.bin
arm_64bit=1
dtoverlay=disable-bt
EOF

mkdir -p boot/overlays
cp -rvf "$UBOOT_DIR/build/u-boot.bin" boot/
cp -rvf config.txt boot/

# 5. Copy Raspberry Pi firmware Blobs and device tree files
cd "$SCRIPT_DIR/firmware/boot"
cp -rvf start4.elf "$SCRIPT_DIR/boot/"
cp -rvf fixup4.dat "$SCRIPT_DIR/boot/"
cp -rvf bootcode.bin "$SCRIPT_DIR/boot/"
cp -rvf bcm2711-rpi-4-b.dtb "$SCRIPT_DIR/boot/"
cp -rvf overlays/disable-bt.dtbo "$SCRIPT_DIR/boot/overlays/"

# 6. Boot U-Boot on QEMU Raspberry Pi 4B
cd "$SCRIPT_DIR"
/tmp/qemu-out/bin/qemu-system-aarch64 \
    -M raspi4b \
    -kernel boot/u-boot.bin \
    -dtb boot/bcm2711-rpi-4-b.dtb \
    -display none \
    -serial mon:stdio

{ set +x; } 2>/dev/null
