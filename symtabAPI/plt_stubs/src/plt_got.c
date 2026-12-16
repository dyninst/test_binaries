/* Tests each weak function's GOT slot before calling it, as crtbeginS.o does
   with __cxa_finalize.  A function reached both through its GOT slot and
   through a call gets a .plt.got stub, which jumps through the GOT slot the
   dynamic linker fills at load, and no .plt entry or .rela.plt relocation. */

extern int got_one(const char *) __attribute__((weak));
extern int got_two(const char *) __attribute__((weak));
extern int got_three(const char *) __attribute__((weak));

int main(int argc, char **argv)
{
    int r = argc;
    if (got_one)
        r += got_one(argv[0]);
    if (got_two)
        r += got_two(argv[0]);
    if (got_three)
        r += got_three(argv[0]);
    return r;
}
