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
`__libc_start_main` in `x0` the way an aarch64 `_start` does. glibc's
`sysdeps/aarch64/start.S` has a form for each way its start file is built:
`Scrt1.o` (PIE) loads `main` from the GOT; `crt1.o` loads `__wrap_main` with
`adrp`/`add` when glibc is built with static-PIE support, and `main` with
`movz`/`movk` (2.27 on) or a literal (2.26 and earlier) when it is not. The
prebuilt programs above all come from one glibc (2.35, built with static-PIE
support), so they cover two forms: `dyn.pie` loads `main` from the GOT, and
the others pass `__wrap_main`, which is `nop; b main`. These cover the rest:

| form | `_start` | as in |
| ---- | -------- | ----- |
| `literal` | `ldr x0, =main` | `crt1.o`, glibc 2.26 and earlier |
| `movz` | `movz x0, #:abs_g3:main` and three `movk` | `crt1.o` of a glibc without static PIE, 2.27 on (e.g. Ubuntu 18.04, Rocky 8) |
| `wrap_main` | `x0` = `__wrap_main`, which is a bare `b main` | `crt1.o` of a glibc with static PIE, 2.27 to 2.32 (e.g. Ubuntu 20.04) |
| `wrap_main_bti` | `x0` = `__wrap_main`, which is `bti c; b main` | the same, 2.33 and 2.42 on, and 2.34 to 2.41 when glibc is built with BTI (e.g. Rocky 10) |
| `adrp` | `adrp x0, main; add x0, x0, :lo12:main` | `main` itself loaded the way glibc loads `__wrap_main` |
| `not_glibc` | passes a string, not `main`, to its first call | another libc |
| `tail_main` | as `movz`, but `main` is only `bti c; b real_main` | clang's `main` that tail-calls, a few functions after `_start` |

`start.S` is the source; each form is selected with `-DFORM_<form>`. Built with
the gcc-11 cross-compiler from Ubuntu 22.04 (aarch64-linux-gnu-gcc-11
11.4.0-1ubuntu1~22.04.4, binutils 2.38):

```
aarch64-linux-gnu-gcc-11 -DFORM_<form> -nostdlib -static -no-pie start.S -o start.<form>.nostripped
aarch64-linux-gnu-strip -o start.<form>.stripped start.<form>.nostripped
```

The `.file` line in `start.S` keeps the build reproducible: two builds give the
same bytes.

`tail_main` puts a function where `crti.o`'s `call_weak_fn` would be, so
`main` is 12 bytes past the call to `__libc_start_main`, not the 8 of
`__wrap_main`. Its `main` must be found as `main`, not as `real_main`.

None of them is meant to run. `not_glibc` has a `main` symbol, but its
`_start` never passes it, so nothing should name a `main` in the stripped
file.
