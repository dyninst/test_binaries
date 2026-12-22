#!/bin/sh
# Build untyped_vars for the host's architecture into <arch>/, or a 32-bit
# x86 program into i386/ with "build.sh -m32". See README.md for the
# toolchains the committed binaries were built with.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
CC=${CC:-gcc}
arch=$(uname -m)
flag=
if [ "${1:-}" = "-m32" ]; then
  arch=i386
  flag=-m32
fi

mkdir -p "$here/$arch"
$CC $flag -O2 -g0 -rdynamic -Wl,--version-script="$here/src/untyped_vars.map" \
  -o "$here/$arch/untyped_vars" "$here/src/untyped_vars.c"
