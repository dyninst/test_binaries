/* #2706: a counter that steps by 2 from 0 with the exit test "!= 9".  It is never
 * equal to 9, so the exit test does not bound it, and the widening to "C minus
 * one step" must not apply: its stride steps over C.
 *
 * step_two(id) looks for id among ids[0], ids[2], ids[4], ... and jumps through
 * the parallel table handlers[] at the index where it finds it:
 *
 *     rax = 0
 *   .Lloop: if (ids[rax] == rdi) goto .Lfound
 *           rax += 2; if (rax != 9) goto .Lloop    -- always taken
 *   .Lfound: jump to handlers[rax]                -- rax even, not bounded by 9
 *
 * Expected CFG: no bound for rax.  Without a bound the table is scanned up to
 * its end marker, which gives the 24 targets .Lh0 .. .Lh23; among them the
 * even ones, .Lh0 .Lh2 .. .Lh22, are those the loop can reach in the table.
 * A bound 2[0,8] (5 targets .Lh0 .. .Lh8) would mean the rule applied; a bound
 * taken from an iteration cut off at the visit limit loses even targets too.
 */
    .text
    .globl step_two
    .type step_two, @function
    .p2align 4, 0xcc
step_two:                         /* rdi = id searched for */
    leaq .Lids(%rip), %r10
    xorl %eax, %eax
.Lloop:
    cmpq (%r10,%rax,8), %rdi      /* ids[rax] */
    je .Lfound
    addq $2, %rax
    cmpq $9, %rax
    jne .Lloop
    xorl %eax, %eax               /* not reached */
    ret
.Lfound:
    leaq .Lhandlers(%rip), %r8
    movq (%r8,%rax,8), %rax
    jmpq *%rax
.Lh0: movl $0x10, %eax
    ret
.Lh1: movl $0x11, %eax
    ret
.Lh2: movl $0x12, %eax
    ret
.Lh3: movl $0x13, %eax
    ret
.Lh4: movl $0x14, %eax
    ret
.Lh5: movl $0x15, %eax
    ret
.Lh6: movl $0x16, %eax
    ret
.Lh7: movl $0x17, %eax
    ret
.Lh8: movl $0x18, %eax
    ret
.Lh9: movl $0x19, %eax
    ret
.Lh10: movl $0x1a, %eax
    ret
.Lh11: movl $0x1b, %eax
    ret
.Lh12: movl $0x1c, %eax
    ret
.Lh13: movl $0x1d, %eax
    ret
.Lh14: movl $0x1e, %eax
    ret
.Lh15: movl $0x1f, %eax
    ret
.Lh16: movl $0x20, %eax
    ret
.Lh17: movl $0x21, %eax
    ret
.Lh18: movl $0x22, %eax
    ret
.Lh19: movl $0x23, %eax
    ret
.Lh20: movl $0x24, %eax
    ret
.Lh21: movl $0x25, %eax
    ret
.Lh22: movl $0x26, %eax
    ret
.Lh23: movl $0x27, %eax
    ret
    .size step_two, .-step_two

    .section .data.rel.ro, "aw"
    .p2align 3
.Lhandlers:
    .quad .Lh0, .Lh1, .Lh2, .Lh3, .Lh4, .Lh5, .Lh6, .Lh7
    .quad .Lh8, .Lh9, .Lh10, .Lh11, .Lh12, .Lh13, .Lh14, .Lh15
    .quad .Lh16, .Lh17, .Lh18, .Lh19, .Lh20, .Lh21, .Lh22, .Lh23
    .quad 0x7fff0000              /* not a code address: ends any scan */

    .section .rodata
    .p2align 3
.Lids:
    .quad 0x100, 0x101, 0x102, 0x103, 0x104, 0x105, 0x106, 0x107
    .quad 0x108, 0x109, 0x10a, 0x10b, 0x10c, 0x10d, 0x10e, 0x10f
    .quad 0x110, 0x111, 0x112, 0x113, 0x114, 0x115, 0x116, 0x117

    .section .note.GNU-stack, "", @progbits
