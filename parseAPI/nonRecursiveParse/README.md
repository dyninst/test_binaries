## Programs for parseAPI's non_recursive_parse test

The test parses `nonrec_caller` without following its call, with no hint for
any other function, and expects that `nonrec_callee` is not parsed and that
the call has a fall-through edge. The programs are only parsed, never run.

They are prebuilt so that the compiler and options Dyninst is built with
cannot remove or inline the two functions: link-time optimization removed
`nonrec_caller` when the test parsed its own executable.

`<arch>/nonrec` is `src/nonrec.c` built with `build.sh` (`gcc -O2`) on a host
of that architecture:

| file | built on | toolchain |
| :--- | :--- | :--- |
| `x86_64/nonrec` | Ubuntu 20.04 | gcc 11.5.0 (`CC=gcc-11`), GNU ld 2.34 |
| `aarch64/nonrec` | Ubuntu 20.04 | gcc 10.5.0, GNU ld 2.34 |
| `ppc64le/nonrec` | Red Hat Enterprise Linux 8.10 | gcc 8.5.0, GNU ld 2.30 |

In each, `nonrec_caller` calls `nonrec_callee` with a direct call instruction
that is not a tail call.
