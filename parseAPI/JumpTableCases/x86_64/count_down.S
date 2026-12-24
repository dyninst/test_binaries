/* #2706: a loop that counts down, for (i = 20; i != 9; i--), and whose counter is
 * the index of a jump table.  The upward widening (a counter that starts below C
 * and steps up to "!= C") must not apply to it.
 *
 * count_down(id) looks for id among records 20, 19, ..., 10 of a table of
 * 16-byte records (an id, then a handler) and jumps to the handler of the
 * record it finds:
 *
 *     rax = 20
 *   .Lloop: if (rec[rax].id == rdi) goto .Lfound
 *           rax -= 1; if (rax != 9) goto .Lloop
 *           return 0                         -- not found
 *   .Lfound: jump to rec[rax].handler        -- rax in [10,20]
 *
 * Expected CFG: the jump at .Lfound has the 11 targets .Lh10 .. .Lh20 and none
 * is lost.  Records 0..9 lead to .Lxlo and records 21, 22 to .Lxhi, both code
 * inside the function: a bound too low at the bottom adds .Lxlo, one too high
 * at the top adds .Lxhi.  With the downward case of the widening the bound is
 * exactly [10,20]; without any bound the whole table is scanned (13 targets).
 */
    .text
    .globl count_down
    .type count_down, @function
    .p2align 4, 0xcc
count_down:                       /* rdi = id searched for */
    leaq .Lrec(%rip), %r10
    movl $20, %eax
.Lloop:
    movq %rax, %r8
    shlq $4, %r8
    cmpq (%r10,%r8,1), %rdi       /* rec[rax].id */
    je .Lfound
    subq $1, %rax
    cmpq $9, %rax
    jne .Lloop
    xorl %eax, %eax               /* not found */
    ret
.Lfound:
    shlq $4, %rax
    leaq .Lrec(%rip), %r8
    movq 8(%r8,%rax,1), %rax
    jmpq *%rax
.Lh10: movl $0x10, %eax
    ret
.Lh11: movl $0x11, %eax
    ret
.Lh12: movl $0x12, %eax
    ret
.Lh13: movl $0x13, %eax
    ret
.Lh14: movl $0x14, %eax
    ret
.Lh15: movl $0x15, %eax
    ret
.Lh16: movl $0x16, %eax
    ret
.Lh17: movl $0x17, %eax
    ret
.Lh18: movl $0x18, %eax
    ret
.Lh19: movl $0x19, %eax
    ret
.Lh20: movl $0x1a, %eax
    ret
.Lxlo: movl $0x30, %eax           /* records 0..9: not reachable */
    ret
.Lxhi: movl $0x31, %eax           /* records 21, 22: not reachable */
    ret
    .size count_down, .-count_down

    .section .data.rel.ro, "aw"
    .p2align 4
.Lrec:                            /* id, handler */
    .quad 0x100, .Lxlo, 0x101, .Lxlo, 0x102, .Lxlo, 0x103, .Lxlo, 0x104, .Lxlo
    .quad 0x105, .Lxlo, 0x106, .Lxlo, 0x107, .Lxlo, 0x108, .Lxlo, 0x109, .Lxlo
    .quad 0x10a, .Lh10
    .quad 0x10b, .Lh11
    .quad 0x10c, .Lh12
    .quad 0x10d, .Lh13
    .quad 0x10e, .Lh14
    .quad 0x10f, .Lh15
    .quad 0x110, .Lh16
    .quad 0x111, .Lh17
    .quad 0x112, .Lh18
    .quad 0x113, .Lh19
    .quad 0x114, .Lh20
    .quad 0x115, .Lxhi            /* after the records searched */
    .quad 0x116, .Lxhi
    .quad 0, 0x7fff0000           /* not a code address: ends any scan */

    .section .note.GNU-stack, "", @progbits
