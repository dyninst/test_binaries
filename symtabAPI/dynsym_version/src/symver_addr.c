/*
 * Two versions of foo, foo@V1 (old) and foo@@V2 (default), both dynamic symbols named "foo", and
 * foo_address, which takes foo's address and so needs a dynamic relocation in .rela.dyn that names
 * foo@@V2.  It is a library of its own: in a library that also calls foo, newer x86-64 linkers
 * (binutils 2.34 and later) make that call through .plt.got with the same .rela.dyn relocation,
 * and .rela.plt then has no slot for foo@@V2.
 */
int foo_v1(void) { return 1; }
int foo_v2(void) { return 2; }
__asm__(".symver foo_v1, foo@V1");
__asm__(".symver foo_v2, foo@@V2");

int foo(void);
int (*foo_address(void))(void) { return &foo; }
