/*
 * aarch64 form of x86_64/call_return (dyninst/dyninst#2699).
 * w0 holds the constant 19 before the call and the callee's return value after it.  The
 * index is that return value minus 16.  A bound analysis that carries w0 = 19 across the
 * call gives the exact bound [3,3] and one target.  Nothing bounds the index, so the read
 * ends at the first entry after the table that is not code.
 *
 * Expected CFG: f's jump has its 4 cases.
 */
        .text
        .globl  f
        .type   f, %function
f:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        mov     w0, #19
        bl      g
        sub     w8, w0, #16
        adrp    x9, T
        add     x9, x9, :lo12:T
        ldrsw   x10, [x9, w8, uxtw #2]
        add     x10, x9, x10
        br      x10
.Lc0:   mov     w0, #10
        b       .Lout
.Lc1:   mov     w0, #11
        b       .Lout
.Lc2:   mov     w0, #12
        b       .Lout
.Lc3:   mov     w0, #13
.Lout:  ldp     x29, x30, [sp], #16
        ret
        .size   f, .-f

        .hidden g
        .type   g, %function
g:
        ret
        .size   g, .-g

        .section .rodata
        .p2align 2
T:      .word   .Lc0-T, .Lc1-T, .Lc2-T, .Lc3-T
        .word   0x7fffffff, 0x7fffffff
