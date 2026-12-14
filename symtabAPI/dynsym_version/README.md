## Test binaries for versioned dynamic symbols

Each file is a shared library whose dynamic relocations name a dynamic symbol
that a choice by name would get wrong: one of two versions of a function, both
named `foo`, or, in `libirelative.so`, no symbol at all beside an unnamed one.
What the tests read is the symbol SymtabAPI attaches to each relocation
(`relocationEntry::getDynSym()`), from the binding table
(`Symtab::getFuncBindingTable()`) and from the table of `.rela.dyn`
relocations the rewriter rebuilds that section from.

The binaries are read, never run.  SymtabAPI parses any architecture, so one
x86-64 runner checks all of them, including the ppc64le call stubs that only a
ppc64 linker writes.  They are prebuilt because the layout under test depends
on the linker: in a library that both calls a function and takes its address,
GNU ld 2.34 and later make the call through `.plt.got`, and `.rela.plt` then
has no slot for it.

They are for dyninst/dyninst#2638's tests
`symtabAPI_plt_symbol_version_{x86_64,ppc64le}`,
`symtabAPI_rela_dyn_symbol_version_{x86_64,ppc64le}` and
`symtabAPI_plt_irelative`.

### What each one is for

| file | pins |
| ---- | ---- |
| `x86_64/libsymver.so` | two versions of `foo`, `foo@V1` and `foo@@V2`, both dynamic symbols named `foo`, and a call to each through its own PLT stub: two `.rela.plt` jump slots that name different symbols with the same name |
| `ppc64le/libsymver.so` | the same on ppc64le, where the call stubs are in `.text` and named in `.symtab`: `00000018.plt_call.foo@V1` and `00000018.plt_call.foo@@V2` |
| `x86_64/libsymver_addr.so` | the two versions of `foo` and a function that takes `foo`'s address: a `.rela.dyn` relocation (`R_X86_64_GLOB_DAT`) that names `foo@@V2` |
| `ppc64le/libsymver_addr.so` | the same on ppc64le (`R_PPC64_ADDR64`) |
| `x86_64/libirelative.so` | a local ifunc called through its PLT stub, so `.rela.plt` holds an `R_X86_64_IRELATIVE` relocation, which names no symbol (index 0) and has the resolver's address as its addend; and an unnamed dynamic symbol beside it, as older linkers' section symbols are (RHEL 8's `libdb-4.7.so` has one for `.init`) |

`foo@V1` and `foo@@V2` are `.dynsym` entries 1 and 2 in the x86_64 files and
2 and 3 in the ppc64le ones, where ld 2.30 puts an unnamed section symbol at
entry 1; `foo_v1` and `foo_v2` in `.symtab` are their definitions.
`libirelative.so`'s resolver is `impl_resolver` in `.symtab`, and its unnamed
dynamic symbol is the exported object `unnamed_marker` with its name cleared.

### How they were built

From the sources in `src/`, with the system compiler and linker of RHEL 8:
GCC 8.5.0 and GNU ld 2.30 (`2.30-119.el8_8.2` on x86_64, `2.30-128.el8_10` on
ppc64le), on an x86_64 and a ppc64le host.

```
gcc -O2 -fPIC -shared -nostdlib -Wl,--version-script=src/symver.map \
    src/symver.c src/symver_old.c -o <arch>/libsymver.so
gcc -O2 -fPIC -shared -nostdlib -Wl,--version-script=src/symver_addr.map \
    src/symver_addr.c -o <arch>/libsymver_addr.so
gcc -fPIC -shared -nostdlib src/irelative.S -o x86_64/libirelative.so
python3 src/clear_dynsym_name.py x86_64/libirelative.so unnamed_marker
```

`clear_dynsym_name.py` sets the `.dynsym` name of `unnamed_marker` to the
empty string in place; nothing else in the file changes.  `symver_old.c` is a
file of its own because its reference to `foo@V1` has to be a separate,
undefined symbol that `.symver` binds to that version.
