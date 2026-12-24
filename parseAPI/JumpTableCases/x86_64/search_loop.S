/* #2706: a search loop whose counter is the index of a jump table (the shape of
 * lzma_properties_decode in liblzma 5.2.4).
 *
 * search_loop(id) looks for id among the ids of 9 records of 32 bytes (the id at
 * offset 0, a handler at 0x18) and jumps to the handler of the record it finds:
 *
 *     rax = 0; r8 = id of record 0
 *   .Lcmp:  if (r8 == rdi) goto .Lfound
 *           rax += 1; if (rax != 9) { r8 = rec[rax].id; goto .Lcmp }
 *           return 8                         -- not found: never reaches the jump
 *   .Lfound: jump to rec[rax].handler        -- rax in [0,8]
 *
 * Expected CFG: the jump at .Lfound has exactly 9 targets, .Lh0 .. .Lh8, under
 * every allocation order.  Records 9 and 10 follow the table and lead to .Lx0
 * and .Lx1, code inside the function, so a bound that is too large shows as
 * extra targets; a bound that is too small loses some of .Lh0 .. .Lh8.
 * The bound analysis has to see that the counter stops at 9: the exit test is
 * "!= 9", and the facts for rax grow by one per pass around the loop.
 */
    .text
    .globl search_loop
    .type search_loop, @function
    .p2align 4, 0xcc
search_loop:                      /* rdi = id searched for */
    leaq .Lrec(%rip), %r10
    xorl %eax, %eax
    movq $0x10, %r8               /* id of record 0 */
    jmp .Lcmp
.Lnext:
    movq %rax, %r8
    shlq $5, %r8
    movq (%r10,%r8,1), %r8        /* r8 = rec[rax].id */
.Lcmp:
    cmpq %r8, %rdi
    je .Lfound
    addq $1, %rax
    cmpq $9, %rax
    jne .Lnext
    movl $8, %eax                 /* not found */
    ret
.Lfound:
    shlq $5, %rax
    leaq .Lrec(%rip), %r8
    movq 0x18(%r8,%rax,1), %rax
    jmpq *%rax
.Lh0: movl $0x20, %eax
    ret
.Lh1: movl $0x21, %eax
    ret
.Lh2: movl $0x22, %eax
    ret
.Lh3: movl $0x23, %eax
    ret
.Lh4: movl $0x24, %eax
    ret
.Lh5: movl $0x25, %eax
    ret
.Lh6: movl $0x26, %eax
    ret
.Lh7: movl $0x27, %eax
    ret
.Lh8: movl $0x28, %eax
    ret
.Lx0: movl $0x30, %eax            /* record 9: not reachable */
    ret
.Lx1: movl $0x31, %eax            /* record 10: not reachable */
    ret
    .size search_loop, .-search_loop

    .section .data.rel.ro, "aw"
    .p2align 5
.Lrec:                            /* id, 0, 0, handler */
    .quad 0x10, 0, 0, .Lh0
    .quad 0x11, 0, 0, .Lh1
    .quad 0x12, 0, 0, .Lh2
    .quad 0x13, 0, 0, .Lh3
    .quad 0x14, 0, 0, .Lh4
    .quad 0x15, 0, 0, .Lh5
    .quad 0x16, 0, 0, .Lh6
    .quad 0x17, 0, 0, .Lh7
    .quad 0x18, 0, 0, .Lh8
    .quad 0x19, 0, 0, .Lx0        /* after the table */
    .quad 0x1a, 0, 0, .Lx1
    .quad 0, 0, 0, 0x7fff0000     /* not a code address: ends any scan */

    .section .note.GNU-stack, "", @progbits
