// Globals of known sizes that have no type information: they are defined in
// assembly, so the compiler emits no debug information for them, and the
// program is built without -g. The program is only parsed, never run.
//
//   name       symbol size   what it is
//   var1       1
//   var2       2
//   var4       4
//   var8       8
//   alias8a    8             two names for one 8-byte variable
//   alias8b    8
//   shared1    1             has the label marker1 at its address
//   marker1    0             a label: no .size, as __TMC_END__ has
//   array16    16            an aggregate
//   nosize     0             an object whose symbol records no size
//   versioned  4 and 8       two versions of one symbol at one address:
//                            versioned@VERS_1 (4 bytes), versioned@@VERS_2 (8)

__asm__(".data\n"
        ".balign 8\n"
        ".globl var1\n"
        ".type var1, %object\n"
        ".size var1, 1\n"
        "var1: .byte 0x11\n"

        ".balign 8\n"
        ".globl var2\n"
        ".type var2, %object\n"
        ".size var2, 2\n"
        "var2: .2byte 0x2222\n"

        ".balign 8\n"
        ".globl var4\n"
        ".type var4, %object\n"
        ".size var4, 4\n"
        "var4: .4byte 0x44444444\n"

        ".balign 8\n"
        ".globl var8\n"
        ".type var8, %object\n"
        ".size var8, 8\n"
        "var8: .8byte 0x8888888888888888\n"

        ".balign 8\n"
        ".globl alias8a\n"
        ".type alias8a, %object\n"
        ".size alias8a, 8\n"
        ".globl alias8b\n"
        ".type alias8b, %object\n"
        ".size alias8b, 8\n"
        "alias8a:\n"
        "alias8b: .8byte 0x8a8a8a8a8a8a8a8a\n"

        ".balign 8\n"
        ".globl marker1\n"
        ".type marker1, %object\n"
        "marker1:\n"
        ".globl shared1\n"
        ".type shared1, %object\n"
        ".size shared1, 1\n"
        "shared1: .byte 0x51\n"

        ".balign 8\n"
        ".globl array16\n"
        ".type array16, %object\n"
        ".size array16, 16\n"
        "array16: .fill 16, 1, 0xa6\n"

        ".balign 8\n"
        ".globl nosize\n"
        ".type nosize, %object\n"
        "nosize: .8byte 0\n"

        // The versions are defined in untyped_vars.map.
        ".balign 8\n"
        ".globl versioned_old\n"
        ".globl versioned_new\n"
        ".type versioned_old, %object\n"
        ".size versioned_old, 4\n"
        ".type versioned_new, %object\n"
        ".size versioned_new, 8\n"
        "versioned_old:\n"
        "versioned_new: .8byte 0x7e7e7e7e7e7e7e7e\n"
        ".symver versioned_old, versioned@VERS_1\n"
        ".symver versioned_new, versioned@@VERS_2\n"
        ".text\n");

int main(void) { return 0; }
