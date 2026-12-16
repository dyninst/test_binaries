## Test binaries for the function binding table

Each file is a dynamically linked executable that imports a few functions, so
the linker gives it a `.plt` and a `.rel[a].plt`.  What the test reads is the
address SymtabAPI records for each stub -- `Symtab::getFuncBindingTable()` --
and how those addresses are laid out differs by architecture and by the
protection features the binary was built with.

The binaries are read, never run.  SymtabAPI parses any architecture, so one
x86-64 runner checks all of them; that is the point of keeping them here
rather than building them during the test.

### What each one is for

| file | pins |
| ---- | ---- |
| `x86_64/dyn` | the ordinary PLT |
| `x86_64/dyn.cet` | the two-level PLT of Intel CET, where calls go through `.plt.sec` |
| `x86_64/dyn.pie` | the same, position independent, with a `.plt.got` entry no `.rela.plt` relocation names |
| `i686/dyn` | the architecture whose `.plt` `sh_entsize` GNU ld still writes as 4, for compatibility with the UnixWare linker |
| `i686/dyn.cet` | the same, with the second PLT; here the lazy entries push a byte offset into `.rel.plt` rather than an index |
| `i686/dyn.pie` | position independent, where every entry reaches the GOT through `%ebx` |
| `i686/dyn.pie.cet` | both at once, which is the default on several distributions: a `.plt.sec` stub whose `jmp *disp(%ebx)` does not name the GOT slot it uses, and a `.plt.got` beside it |
| `aarch64/dyn` | `sh_entsize` zero, which GNU ld writes deliberately (binutils PR ld/26312), and 16-byte stubs |
| `aarch64/dyn.bti-pac` | 24-byte stubs, each beginning with the `bti c` a call lands on |
| `ppc64le/dyn` | ELFv2, where `.plt` holds data and the call stubs are in `.text`, found through `.plt_call` symbols |
| `riscv64/dyn` | a 32-byte PLT header, and a binary whose only dynamic relocations are its PLT's, so `DT_RELA` and `DT_JMPREL` name the same section |
| `riscv64/dyn.zicfilp` | the 48-byte header of the Zicfilp PLT, for landing-pad control flow integrity |
| `aarch64/libtlsdesc.so` | a shared library whose `.rela.plt` holds a TLSDESC relocation, which has no stub of its own, beside an ordinary one |
| `x86_64/libtlsdesc.so` | the same for x86-64 (`-mtls-dialect=gnu2`), where the relocation's slot in the count is the lazy TLSDESC trampoline |
| `i686/libtlsdesc.so` | the same for i686, in `.rel.plt` |
| `riscv64/libplt_only.so` | `DT_RELA` and `DT_JMPREL` naming the same section, as in `riscv64/dyn`, in a shared library |
| `riscv64/dyn.pie.plt_only` | the same in a position independent executable |
| `i686/dyn.pie.cet.lazy` | `i686/dyn.pie.cet` with lazy binding, so `.got.plt` is a section of its own and `_GLOBAL_OFFSET_TABLE_` points into it, past `.got` |
| `i686/dyn.pie.cet.stripped` | `i686/dyn.pie.cet` with no symbol table, so the GOT that `%ebx` points to has to be found without `_GLOBAL_OFFSET_TABLE_` |
| `i686/dyn.pie.cet.gotorder` | `i686/dyn.pie.cet.stripped` linked with the PLT's part of `.got` last, so `.got` starts 4 bytes before the GOT that `%ebx` points to; only `DT_PLTGOT` gives it |
| `x86_64/dyn.cet.nobnd` | the two-level CET PLT as GNU ld 2.46 builds it, whose `.plt.sec` jumps have no BND prefix |
| `x86_64/dyn.pie.cet.pltgot` | a CET PIE whose only stubs are in `.plt.got`, with no `.plt.sec`: each begins with the `endbr64` a call lands on, and its jump is 4 bytes in |

`riscv64/libzicfilp.so` is the library `riscv64/dyn.zicfilp` imports from.  The
test does not open it; it is here so the executable's `DT_NEEDED` can be
resolved by anyone looking at it by hand.  `riscv64/libplt_only.so` is likewise
the library `riscv64/dyn.pie.plt_only` imports `bar` from.

`i686/libcet.so` and `x86_64/libcet.so` are the libraries the four files
above import from.  Each executable reads one variable from it as well.  The
three i686 files are position independent, so the variable has a GOT entry of
its own beside the PLT's slots; `x86_64/dyn.cet.nobnd` is not, and copies the
variable instead (`R_X86_64_COPY`).

The two `plt_only` files are for dyninst/dyninst#2588's
`symtabAPI_rela_jmprel_shared` test, which rewrites them.  `emitElf` moves a
shared library or PIE up by a page, which an executable linked `-no-pie` does
not exercise.

### How they were built

The executables other than `riscv64/dyn.zicfilp` and `riscv64/dyn.pie.plt_only`
are built from `src/plt_stubs.c` in this directory, as

```
$CC $EXTRA -fcf-protection=none -no-pie -o <arch>/dyn src/plt_stubs.c
```

with the variants differing only in flags:

| variant | flags |
| ------- | ----- |
| `dyn` | `-fcf-protection=none -no-pie` |
| `dyn.cet` | `-fcf-protection=full -no-pie` |
| `dyn.pie` | `-fcf-protection=none -fPIE -pie` |
| `dyn.bti-pac` | `-mbranch-protection=standard -no-pie -Wl,-z,force-bti -Wl,-z,pac-plt` |

`-mbranch-protection` alone is not enough for the last of those: it governs the
code the compiler emits, while which PLT the linker builds is settled by a GNU
property that the C runtime files do not carry, so without `-z force-bti` and
`-z pac-plt` the linker quietly builds the ordinary 16-byte stub.

`riscv64/dyn.zicfilp` cannot be built that way at all, for the same reason
carried further: the linker uses the Zicfilp PLT only when every input carries
`GNU_PROPERTY_RISCV_FEATURE_1_CFI_LP_UNLABELED`, and the C runtime files do
not.  It is assembled from `src/zicfilp_exe.s` and `src/zicfilp_lib.s`, which
declare the property by hand, and linked without a C library.  It needs
binutils 2.45 or newer; an older linker accepts the property and builds the
ordinary PLT.

| arch | host | distribution | compiler | linker |
| ---- | ---- | ------------ | -------- | ------ |
| x86_64, i686 | coriander | Ubuntu 20.04.6 | gcc 9.4.0 (`-m32` for i686) | ld 2.34 |
| aarch64 | hopper2 | RHEL 9.8 | gcc 11.5.0 | ld 2.35.2 |
| ppc64le | llnl | RHEL 8.8 | gcc 8.5.0 | ld 2.30 |
| riscv64 | fireflyk3-1 | Ubuntu 26.04 | gcc 15.2.0 | ld 2.46 |

The three `libtlsdesc.so` files are built from `src/tlsdesc.c` without a C
library, on an x86-64 host running Rocky Linux 8.8. aarch64 uses clang 15.0.7
and a GNU ld 2.46 built for aarch64; x86_64 and i686 use gcc 12.2.1 and GNU ld
2.38 from gcc-toolset-12:

```
clang --target=aarch64-linux-gnu -O2 -fPIC -c src/tlsdesc.c
ld -shared -o aarch64/libtlsdesc.so tlsdesc.o

gcc -O2 -fPIC -mtls-dialect=gnu2 -c src/tlsdesc.c
gcc -shared -nostdlib -o x86_64/libtlsdesc.so tlsdesc.o

gcc -m32 -O2 -fPIC -mtls-dialect=gnu2 -c src/tlsdesc.c
gcc -m32 -shared -nostdlib -o i686/libtlsdesc.so tlsdesc.o
```

`riscv64/libplt_only.so` and `riscv64/dyn.pie.plt_only` are assembled from
`src/plt_only_lib.s` and `src/plt_only_pie.s` and linked without a C library,
so their only dynamic relocations are one `R_RISCV_JUMP_SLOT` each.  GNU ld
then points `DT_RELA` at `.rela.plt`.  They were built on an x86-64 host with
binutils 2.46 configured `--target=riscv64-linux-gnu`:

```
as -march=rv64gc -o lib.o src/plt_only_lib.s
as -march=rv64gc -o pie.o src/plt_only_pie.s
ld -shared -soname libplt_only.so -o riscv64/libplt_only.so lib.o
ld -pie --allow-shlib-undefined --dynamic-linker /lib/ld-linux-riscv64-lp64d.so.1 \
   -o riscv64/dyn.pie.plt_only pie.o riscv64/libplt_only.so
```

`--allow-shlib-undefined` is needed because nothing defines the `foo` that
`libplt_only.so` imports; the files are never run.

`i686/dyn.pie.cet.lazy`, `i686/dyn.pie.cet.stripped`,
`i686/dyn.pie.cet.gotorder` and `x86_64/dyn.cet.nobnd` are built from
`src/cet_exe.c` and `src/cet_lib.c` without a C library, since the x86-64 host
they were built on has no 32-bit one.  The compiler is gcc 12.2.1 from
gcc-toolset-12 on Rocky Linux 8.8; the linker is GNU ld 2.46, since ld 2.38
still puts BND on the x86-64 `.plt.sec` jumps.  Every input carries the IBT
property, so ld builds the two-level PLT without being asked.
`i686/dyn.pie.cet.gotorder` takes ld's default script with the `.got` line
changed:

```
gcc -m32 -O1 -fPIC -fcf-protection=full -c src/cet_lib.c
ld -m elf_i386 -shared -soname libcet.so -o i686/libcet.so cet_lib.o
gcc -m32 -O1 -fPIE -fcf-protection=full -c src/cet_exe.c
ld -m elf_i386 -pie --dynamic-linker /lib/ld-linux.so.2 -z lazy \
   -o i686/dyn.pie.cet.lazy cet_exe.o i686/libcet.so
ld -m elf_i386 -pie --dynamic-linker /lib/ld-linux.so.2 -z now -s \
   -o i686/dyn.pie.cet.stripped cet_exe.o i686/libcet.so
ld -m elf_i386 -pie -z now -z relro --verbose |
   sed -n '/^=====/,/^=====/{/^=====/d;p}' |
   sed 's/{ \*(\.got\.plt) \*(\.igot\.plt) \*(\.got) \*(\.igot) }/{ *(.got) *(.igot) *(.got.plt) *(.igot.plt) }/' \
   > gotorder.x
ld -m elf_i386 -pie --dynamic-linker /lib/ld-linux.so.2 -z now -s -T gotorder.x \
   -o i686/dyn.pie.cet.gotorder cet_exe.o i686/libcet.so

gcc -O1 -fPIC -fcf-protection=full -c src/cet_lib.c
ld -shared -soname libcet.so -o x86_64/libcet.so cet_lib.o
gcc -O1 -fPIE -fcf-protection=full -c src/cet_exe.c
ld --dynamic-linker /lib64/ld-linux-x86-64.so.2 \
   -o x86_64/dyn.cet.nobnd cet_exe.o x86_64/libcet.so
```

`x86_64/dyn.pie.cet.pltgot` is built from `src/plt_got.c`.  Each of its
three functions is weak, and is tested through its GOT slot before it is
called, as `crtbeginS.o` does with `__cxa_finalize`; that gives each one a
`.plt.got` stub and no `.rela.plt` relocation.  It was built in the
`ubuntu-25.04` image dyninst/dyninst's CI uses, with gcc 14.2.0 and GNU ld 2.44;
the ld 2.30 and 2.38 of Rocky Linux 8.8 build no `.plt.got` for it.

```
gcc -O1 -fPIE -pie -fcf-protection=full -Wl,-z,ibtplt \
    -o x86_64/dyn.pie.cet.pltgot src/plt_got.c
```

It has a `.linkage` file and no `.expected` one: with no `.rela.plt` there is
nothing for the function binding table to list.

### The expected addresses

Each binary has a `.expected` file beside it listing the stub address for each
imported function, one `0xADDR name` per line.  Every pair in it must appear in
the function binding table; a binary may have further entries, and `ppc64le/dyn`
does.

The addresses come from the linker's own record rather than from anything
Dyninst computed, by whichever of these the file allows:

  - the `<name@plt>` labels `objdump` puts on the stubs, which is most of them
  - for a two-level CET PLT, the relocation each lazy `.plt` entry pushes,
    since `objdump` labels the `.plt.sec` entries while the binding table
    names the `.plt` ones the relocations belong to
  - for ppc64le, the `.plt_call.<name>` symbol the linker leaves on each stub

### Two expectations, not one

`<binary>.expected` gives the stub each relocation belongs to, which is what
`Symtab::getFuncBindingTable()` returns.  `<binary>.linkage` gives the stub a
call lands on, which is what ParseAPI's linkage table has to name.  The two
differ only where Intel CET adds a second PLT in `.plt.sec`: calls go there,
while the relocations belong to the entries in `.plt`.  In `x86_64/dyn.cet`,
`printf` is at 0x401050 in `.expected` and 0x401090 in `.linkage`.  Both come
from what the linker recorded, not from Dyninst.

`ppc64le/dyn` has no `.linkage` file: its call stubs have no `@plt` label to
read.  The `.linkage` files also leave out the one `.plt.got` stub that
`x86_64/dyn.pie`, `i686/dyn.pie` and `i686/dyn.pie.cet` each have, because
Dyninst doesn't name it yet.  `x86_64/dyn.pie.cet.pltgot` is the exception: its
`.linkage` file names its four `.plt.got` stubs at their starts, where calls
land.

The `.linkage` file of `i686/dyn.pie.cet.gotorder` comes from the jumps
themselves instead: each `.plt.sec` stub's `jmp *disp(%ebx)` with `%ebx` at
`DT_PLTGOT`, matched to the `R_386_JUMP_SLOT` at that address.  `objdump`'s
labels are one stub off in this file; the next section says why.

ParseAPI named the `.plt.sec` stubs only on x86-64 until dyninst/dyninst#2482,
which names them on i686 as well.  The `.linkage` files of `i686/dyn.cet` and
`i686/dyn.pie.cet` check that.

### Why the start of `.got` is the wrong base in `i686/dyn.pie.cet.gotorder`

An i686 position-independent PLT stub jumps through `%ebx`:
`jmp *disp(%ebx)`.  The ABI sets `%ebx` to `_GLOBAL_OFFSET_TABLE_`, the address
`DT_PLTGOT` gives, where the PLT's GOT entries begin.  ld's default script puts
those in `.got.plt`, after `.got`, so the start of `.got` is not that address.

This file's script puts everything in one `.got` section with the ordinary
entries first.  The first slot of `.got` holds `cet_value`, a data variable,
and the PLT's part begins 4 bytes later:

| address | contents |
| :--- | :--- |
| 0x3fe0 | start of `.got`: `cet_value` (`R_386_GLOB_DAT`) |
| 0x3fe4 | `DT_PLTGOT`: GOT[0], then two reserved slots |
| 0x3ff0 | `cet_two` jump slot |
| 0x3ff4 | `cet_three` jump slot |
| 0x3ff8 | `cet_one` jump slot |
| 0x3ffc | `cet_four` jump slot |

The first stub, at 0x1050, does `jmp *0xc(%ebx)`.  From `DT_PLTGOT` that is
0x3fe4 + 0xc = 0x3ff0, `cet_two`'s slot.  From the start of `.got` it is
0x3fe0 + 0xc = 0x3fec, a reserved slot with no symbol.  Every stub comes out one
slot short, so each is named for the function before it: 0x1060 calls
`cet_three` but would be named `cet_two`, and 0x1050 would get no name.
`objdump` makes this mistake.

The file is stripped, so it has no `_GLOBAL_OFFSET_TABLE_` symbol and only
`DT_PLTGOT` gives the right base.

### Three things that are not mistakes

`x86_64/dyn.cet`, `i686/dyn.cet` and `i686/dyn.pie.cet` expect addresses in
`.plt`, not the `.plt.sec` addresses `objdump` labels, because the `.expected`
files give the entry the relocation belongs to.

`ppc64le/dyn` yields twelve entries where six stubs exist: six from the
`.plt_call` symbols, which are the stub addresses the `.expected` file names,
and six more in the data `.plt` that the generic path adds.  Only the first six
are asserted.

`objdump` labels the code at 0x2b0 in `aarch64/libtlsdesc.so` `ext_tls@plt`.
It is the lazy TLSDESC trampoline (`DT_TLSDESC_PLT`), not a stub for `ext_tls`:
`objdump` names the `.plt` entries in `.rela.plt` order.  The `.expected` files
of all three `libtlsdesc.so` leave `ext_tls` out.  In `x86_64/libtlsdesc.so`
the trampoline is at 0x1020, right after the one stub; i686 has none.
