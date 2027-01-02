## Code objects for dyninstAPI's springboard_padding AMDGPU tests

The tests rewrite the kernel `tiny` so that it begins with inserted code. A
springboard on AMDGPU is a 32-byte long jump when the relocated code is out of
reach of `s_branch`, and AMDGPU has no trap to fall back on, but `tiny` is a
single 4-byte `s_endpgm`. The compiler aligns the next kernel, `fill`, to 256
bytes and fills the 252 bytes between them with `s_nop 0`. The springboard fits
only if it may use that padding.

| file | what it is |
| :--- | :--- |
| `springboard_padding.hip` | the source: `tiny` and `fill` |
| `amdgpu/springboard_padding_<arch>.co` | the device code object for `<arch>`: gfx908, gfx90a, gfx942, gfx950 |

In each code object `tiny` is at 0x1800 and is 4 bytes long, and `fill` is at
0x1900.

Built with `build.sh` (`ROCM=/opt/rocm-7.0.2`) on Rocky Linux 8.8, x86_64. `-cuid` fixes the HIP compilation-unit id, which clang otherwise derives from the source path, so rebuilding with this toolchain gives the same bytes:

```
AMD clang version 20.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.0.2 25385 0dda3adf56766e0aac0d03173ced3759e1ffecbc)
```
