## Programs for dyninstAPI's untyped_variable_size test

The test looks up each global of these programs and checks the size Dyninst
gives it. No global has type information: they are defined in assembly, and
the programs are built without `-g`, so Dyninst has only each symbol's size
to go by. The programs are only parsed, never run.

They are prebuilt so that the result does not depend on the compiler and
options Dyninst is built with, and so that every architecture, and a 32-bit
program, can be checked on any host.

| symbol | size its symbol records | what it is |
| :--- | :--- | :--- |
| `var1`, `var2`, `var4`, `var8` | 1, 2, 4, 8 | scalars |
| `alias8a`, `alias8b` | 8 | two names for one variable |
| `shared1` | 1 | has the label `marker1` at its address |
| `marker1` | 0 | a label, as `__TMC_END__` is in most programs |
| `array16` | 16 | an aggregate |
| `nosize` | 0 | an object whose symbol records no size |

`<arch>/untyped_vars` is `src/untyped_vars.c` built with `build.sh`
(`gcc -O2 -g0`) on a host of that architecture; `i386/untyped_vars` is built
with `build.sh -m32`:

| file | built on | toolchain |
| :--- | :--- | :--- |
| `x86_64/untyped_vars` | Ubuntu 20.04 | gcc 11.5.0 (`CC=gcc-11`), GNU ld 2.34 |
| `i386/untyped_vars` | Ubuntu 20.04 | gcc 10.5.0 (`CC=gcc-10`, `-m32`), GNU ld 2.34 |
| `aarch64/untyped_vars` | Ubuntu 20.04 | gcc 10.5.0, GNU ld 2.34 |
| `ppc64le/untyped_vars` | Red Hat Enterprise Linux 8.10 | gcc 8.5.0, GNU ld 2.30 |

`readelf -sW <arch>/untyped_vars` shows the sizes above for every program.
