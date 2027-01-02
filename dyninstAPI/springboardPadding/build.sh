#!/bin/sh
# Build the code objects of dyninstAPI's springboard_padding AMDGPU tests into
# amdgpu/. See README.md for the toolchain the committed files were built with.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
ROCM=${ROCM:-/opt/rocm}
out=$here/amdgpu
mkdir -p "$out"
for arch in gfx908 gfx90a gfx942 gfx950; do
  "$ROCM/llvm/bin/clang" -x hip --offload-arch=$arch --offload-device-only \
    --no-gpu-bundle-output -O2 -cuid=springboard_padding -I"$ROCM/include" \
    -o "$out/springboard_padding_$arch.co" "$here/springboard_padding.hip"
done
