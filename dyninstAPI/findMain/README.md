## Test binaries for `image::findMain()`

There are no GPU binaries because NVIDIA and AMD don't have a `main`
as their entry point.

Each binary is generated from the input

```C
#include <stdio.h>

int main() {
  printf("Hello");
  return 0;
}
```

Each was built with the gcc-11 cross-compilers from Ubuntu 22.04

```
riscv64-linux-gnu-gcc-11 (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0
x86_64-linux-gnu-gcc-11 (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0
i686-linux-gnu-gcc-11 (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0
powerpc64-linux-gnu-gcc-11 (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0
aarch64-linux-gnu-gcc-11 (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0
```

Flags used to build each variant

| linkage | PIE | flags |
| ------- | --- |----- |
| dynamic | N | -no-pie  |
| dynamic | Y | -pie  |
| static | N | -static -no-pie  |
| static | Y | -static-pie  |

`x86_64/dyn.pie.norelax` is the same program built with

```
gcc -fPIE -pie -Wl,--no-relax
```

using gcc 12.2.1 and binutils 2.38 (gcc-toolset-12 on RHEL 8). Without
relaxation, `_start` loads the address of `main` from the GOT
(`mov main@GOTPCREL(%rip),%rdi`) instead of computing it with `lea`.
Stripped, the address found for `main` is in `.got`, not in code.

`aarch64/start.<form>` are small programs whose `_start` hands `main` to
`__libc_start_main` in `x0` the way one of glibc's other `_start` variants
does. The prebuilt programs above all come from one glibc, so they cover two
forms: `dyn.pie` loads `main` from the GOT, and the others pass `__wrap_main`,
which is `nop; b main`. These cover the rest:

| form | `_start` | as in |
| ---- | -------- | ----- |
| `adrp` | `adrp x0, main; add x0, x0, :lo12:main` | non-PIC `_start` without `__wrap_main` |
| `literal` | `ldr x0, =main` | older non-PIC `_start` |
| `wrap_main` | `x0` = `__wrap_main`, which is a bare `b main` | glibc 2.31 (Ubuntu 20.04) |
| `not_glibc` | passes a string, not `main`, to its first call | another libc |

`start.S` is the source; each form is selected with `-DFORM_<form>`. Built with
the gcc-11 cross-compiler from Ubuntu 22.04 (aarch64-linux-gnu-gcc-11
11.4.0-1ubuntu1~22.04.4, binutils 2.38):

```
aarch64-linux-gnu-gcc-11 -DFORM_<form> -nostdlib -static -no-pie start.S -o start.<form>.nostripped
aarch64-linux-gnu-strip -o start.<form>.stripped start.<form>.nostripped
```

None of them is meant to run. `not_glibc` has a `main` symbol, but its
`_start` never passes it, so nothing should name a `main` in the stripped
file.
