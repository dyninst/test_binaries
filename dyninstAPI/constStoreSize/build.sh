#!/bin/sh
# Build const_store for the host's architecture into <arch>/. See README.md
# for the toolchains the committed binaries were built with.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
CC=${CC:-gcc}
arch=$(uname -m)

mkdir -p "$here/$arch"
$CC -O2 -g0 -o "$here/$arch/const_store" "$here/src/const_store.c"
