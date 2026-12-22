#!/bin/sh
# Build the programs of dyninstAPI's far_rip_relative tests into x86_64/.
# Run on an x86_64 host. See README.md for the toolchain the committed
# binaries were built with.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
src=$here/src
out=$here/x86_64
CC=${CC:-gcc}
# The debug information names the sources relative to this directory, not
# by the path of the checkout they were built in.
FLAGS="-O2 -g -fdebug-prefix-map=$here=."

mkdir -p "$out"

# Position-independent executable, linked at 4 GiB.
$CC $FLAGS -fPIE -pie -Wl,-Ttext-segment=0x100000000 \
  -o "$out/far_rip_relative_mutatee" "$src/far_rip_relative_mutatee.c"

# Position-dependent executable.
$CC $FLAGS -fno-pie -no-pie \
  -o "$out/far_rip_relative_mutatee_nopie" "$src/far_rip_relative_mutatee.c"

# The same code as a shared library, and the program that loads it. The
# program has no run path: the test puts the rewritten library's directory
# in LD_LIBRARY_PATH.
$CC $FLAGS -fPIC -shared -fvisibility=hidden -DFAR_RIP_RELATIVE_SHLIB \
  -o "$out/libfar_rip_relative_shlib.so" "$src/far_rip_relative_mutatee.c"
$CC $FLAGS -o "$out/far_rip_relative_host" "$src/far_rip_relative_host.c" \
  -L"$out" -lfar_rip_relative_shlib
