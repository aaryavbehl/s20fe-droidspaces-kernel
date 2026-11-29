# Building Droidspaces r8q v1.1.0

## Requirements

- Linux x86_64 build machine
- Android Clang 22.0.2, revision r596125
- ARM64 and ARM32 GNU cross-compilation tools
- GNU Make, Git, Python 3 and Perl
- Flex, Bison and OpenSSL development libraries
- Standard Linux kernel build dependencies

## Obtain and patch source

Run from the repository directory:

    git clone https://github.com/LineageOS/android_kernel_samsung_sm8250.git linux-r8q

    git -C linux-r8q checkout --detach "$(cat SOURCE_COMMIT)"

    git -C linux-r8q apply --check "$(realpath patches/droidspaces.patch)"

    git -C linux-r8q apply "$(realpath patches/droidspaces.patch)"

Alternatively, extract the corresponding source archive, which
already contains the tracked source modifications.

## Build

Add the Android Clang toolchain to PATH:

    export PATH="/path/to/clang-r596125/bin:$PATH"

Compile the kernel:

    JOBS=4 bash scripts/build.sh linux-r8q build

Output:

    build/arch/arm64/boot/Image

Build timestamps and environment differences may prevent
byte-for-byte reproduction of the original binary.

The archived source may also produce a different kernel
release suffix because it does not contain Git metadata.

## Android boot packaging

The successfully tested boot image used:

- Boot header version 2.
- 4096-byte pages.
- Raw ARM64 Image.
- Original LZ4 Magisk ramdisk.
- Three original device tree blobs.
- Unsigned embedded AVB metadata.
- 64 MiB boot partition.

The kernel was replaced while preserving the original
ramdisk, device trees and boot header settings.

The embedded AVB hash was recalculated and verified
using AOSP avbtool 1.4.0.

The raw Image is not a complete boot image and must
not be flashed directly to the boot partition.

Personal Magisk-patched boot images are not distributed
as portable installation packages.
