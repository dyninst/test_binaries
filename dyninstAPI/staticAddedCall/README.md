## Static programs for dyninstAPI's static_added_call test

The test links an archive into a static program and calls one of the
archive's functions. That function calls back into the program (`record`) and
into the program's libc (`getenv`). On ppc64le each of those calls must switch
r2 to the TOC the callee runs with.

### `ppc64le/multitoc`

Its `.got` is larger than 64 KiB, so ld splits it into two TOC groups. `record`
is in the second group: its global entry sets r2 to 0x1010bf00, while the
linker-defined `.TOC.` symbol (the first TOC) is 0x10100400. A rewriter that
gives `record` the `.TOC.` value makes it store `seen` through the wrong TOC,
and the program exits with 1.

Built with `build.sh` (sources `gen.py` and `mutatee.c`) on Ubuntu 20.04:

```
gcc (Ubuntu 9.4.0-1ubuntu1~20.04.2) 9.4.0
GNU ld (GNU Binutils for Ubuntu) 2.34
glibc 2.31
```

It is a POWER8 binary: it was built on a POWER8 host, and this gcc targets
`-mcpu=power8` by default. It runs on POWER8 and later processors.

`-mcmodel=small` makes every global access a 16-bit TOC-relative load, so the
6000 addresses taken in each of `part0.c` and `part1.c` need more than one TOC.
