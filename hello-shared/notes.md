Build Notes – AArch64 Shared Library

1. Toolchain Used

Cross-compiler: aarch64-linux-gcc

Target architecture: ARM64 (AArch64)

Build environment: Linux (x86_64 host)

Build system: GNU Make

2. Build Command

make clean
make

The Makefile performs the following:

Compiles message.c into message.o using -fPIC.

Creates the shared library libmessage.so using -shared.

Links main.c against libmessage.so using -L. and -lmessage.

3. Runtime Loader Choice

The executable is dynamically linked.

ELF interpreter: /lib/ld-linux-aarch64.so.1

Runtime shared library search path is configured using LD_LIBRARY_PATH.

Example:

export LD_LIBRARY_PATH=$PATH:`pwd`
The executable is intended to run on an AArch64 Linux target with the appropriate dynamic loader and shared libraries.

4. Problems Solved

Configured the AArch64 cross-compilation toolchain.

Used -fPIC to generate position-independent object code.

Created and linked the shared library successfully.

Investigated the ldd: not a dynamic executable error. Identified that the executable targets AArch64 while the development host uses a different architecture.

Used file and readelf to verify the ELF architecture, dynamic linking status, and interpreter.

Configured Git author identity and committed the project to the assignment branch.
