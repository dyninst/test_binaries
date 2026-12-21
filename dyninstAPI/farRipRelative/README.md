## Programs for dyninstAPI's far_rip_relative tests

The tests rewrite a program so that the instrumentation is more than 2 GiB
away from the code and data it refers to, and run the result. Each program
has a 2.5 GiB zero-initialized array (`pad`), which takes no space in the
file, between its data and the place where the rewriter adds its sections.
The functions the tests instrument are written in assembly in
`src/far_rip_relative_mutatee.c`, so their instructions are fixed.

The programs are prebuilt because their layout must not depend on how
Dyninst is being built: at `-O0` GCC emitted the variables in the section the
assembly had last selected, and link-time optimization made the variables
local or removed the array.

### `x86_64/`

| file | what it is |
| :--- | :--- |
| `far_rip_relative_mutatee` | position-independent executable linked at 4 GiB (`-Wl,-Ttext-segment=0x100000000`) |
| `far_rip_relative_mutatee_nopie` | position-dependent executable at the linker's default address |
| `libfar_rip_relative_shlib.so` | the same code as a shared library (`-DFAR_RIP_RELATIVE_SHLIB`, hidden visibility) |
| `far_rip_relative_host` | loads the library and calls `far_rip_relative_main`; it has no run path, the test sets `LD_LIBRARY_PATH` |

Built with `build.sh` (`CC=gcc-11`) on Ubuntu 20.04, x86_64:

```
gcc-11 (Ubuntu 11.5.0-10ubuntu1~20~ppa3) 11.5.0
GNU ld (GNU Binutils for Ubuntu) 2.34
glibc 2.31
```

The programs are run by the tests. They need glibc symbol versions up to
`GLIBC_2.3.4` only.
