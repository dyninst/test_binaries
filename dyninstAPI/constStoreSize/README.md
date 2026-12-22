## Programs for dyninstAPI's const_store_size test

The test rewrites the program of the host's architecture so that
`store_point` begins with inserted code that does

    var1 = VALUE1; var2 = VALUE2; var4 = VALUE4; var8 = VALUE8;
    copy8 = source8;

and then runs it. `main` calls `store_point`, checks every variable, and
checks that the 8 guard bytes directly after each stored variable are
untouched; it exits with 0 only if all are right. Run as it is, without the
inserted code, the program exits with 1.

The variables are defined in assembly, so each is directly followed by its
guard, and the programs are built without `-g`: the test gives each variable a
type of its size.

They are prebuilt so that the layout, and with it what a store of the wrong
size overwrites, does not depend on the compiler and options Dyninst is built
with.

| symbol | size | what the inserted code does |
| :--- | :--- | :--- |
| `var1`, `var2`, `var4`, `var8` | 1, 2, 4, 8 | stores a constant of that size |
| `source8`, `copy8` | 8, 8 | copies `source8` to `copy8` |
| `guard1`, `guard2`, `guard4`, `guard8`, `guard_copy8` | 8 each | nothing: each must keep its `0xa5` bytes |

`<arch>/const_store` is `src/const_store.c` built with `build.sh`
(`gcc -O2 -g0`) on a host of that architecture. The test runs the rewritten
program, so each was built on an old C library:

| file | built on | toolchain | C library |
| :--- | :--- | :--- | :--- |
| `x86_64/const_store` | Rocky Linux 8.8 | gcc 8.5.0, GNU ld 2.30 | glibc 2.28 |
| `aarch64/const_store` | Ubuntu 20.04 | gcc 10.5.0, GNU ld 2.34 | glibc 2.31 |
| `ppc64le/const_store` | Red Hat Enterprise Linux 8.10 | gcc 8.5.0, GNU ld 2.30 | glibc 2.28 |
