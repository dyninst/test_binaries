/* Imports four functions and one variable from libcet.so, with no C library.
   In a position independent executable the variable has a GOT entry of its
   own, beside the PLT's slots; an executable that is not copies it instead. */

extern int cet_value;
int cet_one(int);
int cet_two(int);
int cet_three(int);
int cet_four(int);

int run(void)
{
    return cet_four(cet_three(cet_two(cet_one(cet_value))));
}

void _start(void)
{
    run();
    for (;;)
        ;
}
