## Test binary for the rewriter's lookup of non-allocated sections

`x86_64/libstrtab.so` is a shared library whose `.strtab` is exactly as large as its `.dynsym` (0x120 bytes each).

When SymtabAPI rewrites a binary, it writes the regenerated dynamic sections (`.dynsym`, `.dynstr`, `.gnu.hash`, ...) from Regions at address 0, and every section that is not allocated (`.symtab`, `.strtab`, ...) is at address 0 too. A rewriter that looks up an old section's Region by (address, size) finds the new `.dynsym` Region for this library's `.strtab`. It then copies the old `.strtab` and pairs it with the regenerated `.symtab`, so the rewritten library's symbol names are wrong (dyninst/dyninst#2784).

The library is read and rewritten, never run, so any host can check it. It is prebuilt because the sizes depend on the compiler and the linker.

It is for dyninst/dyninst#2785's test `symtabAPI_nonalloc_section_lookup`, which rewrites it with `Symtab::emit` and checks that every function name of `.symtab` is still there. That test also checks that the rewritten `.dynsym` is as large as the original `.strtab`, so it reports when the library no longer tests the lookup.

### How it was built

From `src/libstrtab.c`, with gcc 15.2.0 and GNU ld 2.30:

```
cd src
gcc -O0 -fPIC -shared -nostdlib -g0 -Wl,--hash-style=gnu -o ../x86_64/libstrtab.so libstrtab.c
```

Compile from `src`: the file name given to gcc is stored in `.strtab`. The length of the name of the local function `pad_*` sets the size of `.strtab`. With another toolchain, adjust it until `readelf -SW` shows `.strtab` and `.dynsym` with the same size.
