#!/usr/bin/env bash
set -Eeuo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(realpath "${1:?Specify source directory}")"

mkdir -p "${2:?Specify output directory}"
OUT="$(realpath "$2")"

JOBS="${JOBS:-4}"

if [ -e "$SRC/.git" ]; then
    test "$(git -C "$SRC" rev-parse HEAD)" = \
         "$(cat "$REPO/SOURCE_COMMIT")"

    git -C "$SRC" apply --reverse --check \
        "$REPO/patches/droidspaces.patch"
fi

clang --version

cp "$REPO/configs/droidspaces.config" "$OUT/.config"

ARGS=(
    O="$OUT"
    ARCH=arm64
    LLVM=1
    LLVM_IAS=1
    CC=clang
    LD=ld.lld
    AR=llvm-ar
    NM=llvm-nm
    OBJCOPY=llvm-objcopy
    OBJDUMP=llvm-objdump
    STRIP=llvm-strip
    READELF=llvm-readelf
    CROSS_COMPILE=aarch64-linux-gnu-
    CROSS_COMPILE_ARM32=arm-linux-gnueabi-
    CLANG_TRIPLE=aarch64-linux-gnu-
)

make -C "$SRC" "${ARGS[@]}" olddefconfig
make -C "$SRC" "${ARGS[@]}" -j"$JOBS" Image

test -s "$OUT/arch/arm64/boot/Image"

sha256sum "$OUT/arch/arm64/boot/Image"

echo "Kernel: $OUT/arch/arm64/boot/Image"
