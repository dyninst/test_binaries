/*
 * aarch64 form of x86_64 callee_saved (dyninst/dyninst#2699).
 * The index is in w19, which a callee must preserve, and is range-checked before the call.
 * The bound [0,3] holds after the call.  The two entries after the table lead to code in f
 * that only a read past the 4 cases reaches, so a lost bound shows as 6 targets.
 *
 * Expected CFG: f's jump has its 4 cases.
 */
        .text
        .globl  f
        .type   f, %function
f:
        stp     x29, x30, [sp, #-32]!
        mov     x29, sp
        str     x19, [sp, #16]
        mov     w19, w0
        cmp     w19, #3
        b.hi    .Ldef
        bl      g
        adrp    x9, T
        add     x9, x9, :lo12:T
        ldrsw   x10, [x9, w19, uxtw #2]
        add     x10, x9, x10
        br      x10
.Lc0:   mov     w0, #10
        b       .Lout
.Lc1:   mov     w0, #11
        b       .Lout
.Lc2:   mov     w0, #12
        b       .Lout
.Lc3:   mov     w0, #13
        b       .Lout
.Ldef:  mov     w0, #0
.Lout:  ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
/* Reached only by reading past the table's 4 entries. */
.Lp0:   mov     w0, #20
        b       .Lout
.Lp1:   mov     w0, #21
        b       .Lout
        .size   f, .-f

        .hidden g
        .type   g, %function
g:
        ret
        .size   g, .-g

        .section .rodata
        .p2align 2
T:      .word   .Lc0-T, .Lc1-T, .Lc2-T, .Lc3-T
        .word   .Lp0-T, .Lp1-T
        .word   0x7fffffff, 0x7fffffff
