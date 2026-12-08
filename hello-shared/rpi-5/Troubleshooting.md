
shubh-rpi@raspberrypi:~ $ ls   
Bookshelf  Desktop  Documents  Downloads  libmessage.so  main  Music  MyDriverModules  Pictures  Public  Templates  test.py  Videos

shubh-rpi@raspberrypi:~ $ file main
main: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, with debug_info, not stripped
shubh-rpi@raspberrypi:~ $ ls   

shubh-rpi@raspberrypi:~ $ file libmessage.so
libmessage.so: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, with debug_info, not stripped
shubh-rpi@raspberrypi:~ $ export LD_LIBRARY_PATH=$PWD:$LD_LIBRARY_PATH
shubh-rpi@raspberrypi:~ $ ldd main
	not a dynamic executable
shubh-rpi@raspberrypi:~ $ ./main
-bash: ./main: cannot execute: required file not found

Troubleshooting :

1) shubh-rpi@raspberrypi:~ $ readelf -l ./main | grep interpreter
      [Requesting program interpreter: /lib/ld-linux-aarch64.so.1]

2) shubh-rpi@raspberrypi:~ $ readelf -d ./main

Dynamic section at offset 0xd80 contains 29 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libmessage.so]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000000c (INIT)               0x5d0
 0x000000000000000d (FINI)               0x7ac
 0x0000000000000019 (INIT_ARRAY)         0x1d70
 0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x1d78
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x258
 0x000000006ffffef5 (GNU_HASH)           0x298
 0x0000000000000005 (STRTAB)             0x3a8
 0x0000000000000006 (SYMTAB)             0x2b8
 0x000000000000000a (STRSZ)              169 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000003 (PLTGOT)             0x1f90
 0x0000000000000002 (PLTRELSZ)           120 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x558
 0x0000000000000007 (RELA)               0x498
 0x0000000000000008 (RELASZ)             192 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x0000000000000018 (BIND_NOW)           
 0x000000006ffffffb (FLAGS_1)            Flags: NOW PIE
 0x000000006ffffffe (VERNEED)            0x468
 0x000000006fffffff (VERNEEDNUM)         1
 0x000000006ffffff0 (VERSYM)             0x452
 0x000000006ffffff9 (RELACOUNT)          4
 0x0000000000000000 (NULL)               0x0

3) shubh-rpi@raspberrypi:~ $ ls -l /lib/ld-linux-aarch64.so.1
ls: cannot access '/lib/ld-linux-aarch64.so.1': No such file or directory

4) shubh-rpi@raspberrypi:~ $ file ./libmessage.so
./libmessage.so: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, with debug_info, not stripped

5) shubh-rpi@raspberrypi:~ $ readelf -h ./libmessage.so | grep Machine
  Machine:                           AArch64

6) shubh-rpi@raspberrypi:~ $ find /lib /usr/lib -name 'ld-linux*' 2>/dev/null
/usr/lib/arm-linux-gnueabihf/ld-linux-armhf.so.3
/usr/lib/ld-linux-armhf.so.3

7) shubh-rpi@raspberrypi:~ $ uname -n
raspberrypi

8) shubh-rpi@raspberrypi:~ $ uname -m
aarch64

9) shubh-rpi@raspberrypi:~ $ dpkg --print-architecture
armhf

10)shubh-rpi@raspberrypi:~ $ dpkg --print-architecture
getconf LONG_BIT
armhf
32

11)shubh-rpi@raspberrypi:~ $ gcc -dumpmachine
arm-linux-gnueabihf

12) shubh-rpi@raspberrypi:~ $ file /bin/ls
/bin/ls: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-armhf.so.3, BuildID[sha1]=73a3ba02d9f4bf3632cbebe139c6a844ca5076d3, for GNU/Linux 3.2.0, stripped
shubh-rpi@raspberrypi:~ $ file /usr/lib/arm-linux-gnueabihf/ld-linux-armhf.so.3
/usr/lib/arm-linux-gnueabihf/ld-linux-armhf.so.3: ELF 32-bit LSB shared object, ARM, EABI5 version 1 (SYSV), dynamically linked, BuildID[sha1]=83e849c1d4e330ec55ba8862d3a4dc8c4db38f5a, stripped

13) shubh-rpi@raspberrypi:~ $ readelf -h /bin/ls
ELF Header:
  Magic:   7f 45 4c 46 01 01 01 00 00 00 00 00 00 00 00 00 
  Class:                             ELF32
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              EXEC (Executable file)
  Machine:                           ARM
  Version:                           0x1
  Entry point address:               0x13c78
  Start of program headers:          52 (bytes into file)
  Start of section headers:          132308 (bytes into file)
  Flags:                             0x5000400, Version5 EABI, hard-float ABI
  Size of this header:               52 (bytes)
  Size of program headers:           32 (bytes)
  Number of program headers:         9
  Size of section headers:           40 (bytes)
  Number of section headers:         29
  Section header string table index: 28

14) Downloaded “armv7-eabihf—glibc--stable-2026.08-1”  (https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2026.08-1.tar.xz)

15) Build all the files again

assignment/yocto-introduction-course/hello-shared/rpi-5$ ls -la 
total 60
drwxrwxr-x 2 code4fun code4fun 4096 Dec  9 02:06 .
drwxrwxr-x 5 code4fun code4fun 4096 Dec  9 01:56 ..
-rw-rw-r-- 1 code4fun code4fun  673 Dec  9 02:06 build.log
-rwxrwxr-x 1 code4fun code4fun 8292 Dec  9 02:06 libmessage.so
-rwxrwxr-x 1 code4fun code4fun 9036 Dec  9 02:06 main
-rw-rw-r-- 1 code4fun code4fun   85 Dec  9 02:02 main.c
-rw-rw-r-- 1 code4fun code4fun  926 Dec  9 02:04 Makefile
-rw-rw-r-- 1 code4fun code4fun   94 Dec  9 02:02 message.c
-rw-rw-r-- 1 code4fun code4fun   27 Dec  9 02:02 message.h
-rw-rw-r-- 1 code4fun code4fun 2668 Dec  9 02:06 message.o
-rwxr-xr-x 1 code4fun code4fun  315 Dec  9 02:06 verify

16) Embedded_linux/assignment/yocto-introduction-course/hello-shared/rpi-5$ scp -r libmessage.so main shubh-rpi@192.168.0.126:/home/shubh-rpi/

17) On the RPI Board:
shubh-rpi@raspberrypi:~ $ ls
Bookshelf  Desktop  Documents  Downloads  libmessage.so  main  Music  MyDriverModules  Pictures  Public  Templates  test.py  Videos
shubh-rpi@raspberrypi:~ $ 
shubh-rpi@raspberrypi:~ $ 
shubh-rpi@raspberrypi:~ $ export LD_LIBRARY_PATH=$PWD:$LD_LIBRARY_PATH
shubh-rpi@raspberrypi:~ $ ldd ./main
	/usr/lib/arm-linux-gnueabihf/libarmmem-${PLATFORM}.so => /usr/lib/arm-linux-gnueabihf/libarmmem-v8l.so (0xf7a80000)
	libmessage.so => /home/shubh-rpi/libmessage.so (0xf7aa0000)
	libc.so.6 => /lib/arm-linux-gnueabihf/libc.so.6 (0xf78f5000)
	/lib/ld-linux-armhf.so.3 (0xf7aa9000)
shubh-rpi@raspberrypi:~ $ ./main

Hello from a shared library!
