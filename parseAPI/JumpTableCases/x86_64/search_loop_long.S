/* #2706: search_loop with 40 records, more than the visit limit of the bound
 * analysis (IN_QUEUE_LIMIT, 10).  Same code as search_loop.S, with "!= 40" as the
 * exit test of the loop:
 *
 *     rax = 0; r8 = id of record 0
 *   .Lcmp:  if (r8 == rdi) goto .Lfound
 *           rax += 1; if (rax != 40) { r8 = rec[rax].id; goto .Lcmp }
 *           return 8                         -- not found
 *   .Lfound: jump to rec[rax].handler        -- rax in [0,39]
 *
 * Expected CFG: the jump at .Lfound has exactly 40 targets, .Lh0 .. .Lh39.
 * Records 40 and 41 follow the table and lead to .Lx0 and .Lx1, code inside
 * the function, so a bound that is too large shows as extra targets.  A bound
 * analysis that counts one pass per value of rax cannot reach 39 within the
 * visit limit; it has to widen the counter to the exit test.
 */
    .text
    .globl search_loop_long
    .type search_loop_long, @function
    .p2align 4, 0xcc
search_loop_long:                 /* rdi = id searched for */
    leaq .Lrec(%rip), %r10
    xorl %eax, %eax
    movq $0x1000, %r8             /* id of record 0 */
    jmp .Lcmp
.Lnext:
    movq %rax, %r8
    shlq $5, %r8
    movq (%r10,%r8,1), %r8        /* r8 = rec[rax].id */
.Lcmp:
    cmpq %r8, %rdi
    je .Lfound
    addq $1, %rax
    cmpq $40, %rax
    jne .Lnext
    movl $8, %eax                 /* not found */
    ret
.Lfound:
    shlq $5, %rax
    leaq .Lrec(%rip), %r8
    movq 0x18(%r8,%rax,1), %rax
    jmpq *%rax
.Lh0: movl $0x100, %eax
    ret
.Lh1: movl $0x101, %eax
    ret
.Lh2: movl $0x102, %eax
    ret
.Lh3: movl $0x103, %eax
    ret
.Lh4: movl $0x104, %eax
    ret
.Lh5: movl $0x105, %eax
    ret
.Lh6: movl $0x106, %eax
    ret
.Lh7: movl $0x107, %eax
    ret
.Lh8: movl $0x108, %eax
    ret
.Lh9: movl $0x109, %eax
    ret
.Lh10: movl $0x10a, %eax
    ret
.Lh11: movl $0x10b, %eax
    ret
.Lh12: movl $0x10c, %eax
    ret
.Lh13: movl $0x10d, %eax
    ret
.Lh14: movl $0x10e, %eax
    ret
.Lh15: movl $0x10f, %eax
    ret
.Lh16: movl $0x110, %eax
    ret
.Lh17: movl $0x111, %eax
    ret
.Lh18: movl $0x112, %eax
    ret
.Lh19: movl $0x113, %eax
    ret
.Lh20: movl $0x114, %eax
    ret
.Lh21: movl $0x115, %eax
    ret
.Lh22: movl $0x116, %eax
    ret
.Lh23: movl $0x117, %eax
    ret
.Lh24: movl $0x118, %eax
    ret
.Lh25: movl $0x119, %eax
    ret
.Lh26: movl $0x11a, %eax
    ret
.Lh27: movl $0x11b, %eax
    ret
.Lh28: movl $0x11c, %eax
    ret
.Lh29: movl $0x11d, %eax
    ret
.Lh30: movl $0x11e, %eax
    ret
.Lh31: movl $0x11f, %eax
    ret
.Lh32: movl $0x120, %eax
    ret
.Lh33: movl $0x121, %eax
    ret
.Lh34: movl $0x122, %eax
    ret
.Lh35: movl $0x123, %eax
    ret
.Lh36: movl $0x124, %eax
    ret
.Lh37: movl $0x125, %eax
    ret
.Lh38: movl $0x126, %eax
    ret
.Lh39: movl $0x127, %eax
    ret
.Lx0: movl $0x30, %eax            /* record 40: not reachable */
    ret
.Lx1: movl $0x31, %eax            /* record 41: not reachable */
    ret
    .size search_loop_long, .-search_loop_long

    .section .data.rel.ro, "aw"
    .p2align 5
.Lrec:                            /* id, 0, 0, handler */
    .quad 0x1000, 0, 0, .Lh0
    .quad 0x1001, 0, 0, .Lh1
    .quad 0x1002, 0, 0, .Lh2
    .quad 0x1003, 0, 0, .Lh3
    .quad 0x1004, 0, 0, .Lh4
    .quad 0x1005, 0, 0, .Lh5
    .quad 0x1006, 0, 0, .Lh6
    .quad 0x1007, 0, 0, .Lh7
    .quad 0x1008, 0, 0, .Lh8
    .quad 0x1009, 0, 0, .Lh9
    .quad 0x100a, 0, 0, .Lh10
    .quad 0x100b, 0, 0, .Lh11
    .quad 0x100c, 0, 0, .Lh12
    .quad 0x100d, 0, 0, .Lh13
    .quad 0x100e, 0, 0, .Lh14
    .quad 0x100f, 0, 0, .Lh15
    .quad 0x1010, 0, 0, .Lh16
    .quad 0x1011, 0, 0, .Lh17
    .quad 0x1012, 0, 0, .Lh18
    .quad 0x1013, 0, 0, .Lh19
    .quad 0x1014, 0, 0, .Lh20
    .quad 0x1015, 0, 0, .Lh21
    .quad 0x1016, 0, 0, .Lh22
    .quad 0x1017, 0, 0, .Lh23
    .quad 0x1018, 0, 0, .Lh24
    .quad 0x1019, 0, 0, .Lh25
    .quad 0x101a, 0, 0, .Lh26
    .quad 0x101b, 0, 0, .Lh27
    .quad 0x101c, 0, 0, .Lh28
    .quad 0x101d, 0, 0, .Lh29
    .quad 0x101e, 0, 0, .Lh30
    .quad 0x101f, 0, 0, .Lh31
    .quad 0x1020, 0, 0, .Lh32
    .quad 0x1021, 0, 0, .Lh33
    .quad 0x1022, 0, 0, .Lh34
    .quad 0x1023, 0, 0, .Lh35
    .quad 0x1024, 0, 0, .Lh36
    .quad 0x1025, 0, 0, .Lh37
    .quad 0x1026, 0, 0, .Lh38
    .quad 0x1027, 0, 0, .Lh39
    .quad 0x2000, 0, 0, .Lx0      /* after the table */
    .quad 0x2001, 0, 0, .Lx1
    .quad 0, 0, 0, 0x7fff0000     /* not a code address: ends any scan */

    .section .note.GNU-stack, "", @progbits
