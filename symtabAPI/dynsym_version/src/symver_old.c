/*
 * A call to the old version, foo@V1, through its own PLT stub.  It is in a file of its own because
 * the reference to foo@V1 has to be a separate, undefined symbol (foo_old) that .symver binds to
 * that version.
 */
int foo_old(void);
__asm__(".symver foo_old, foo@V1");
int call_old(void) { return foo_old() + 10; }
