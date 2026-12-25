/* #2693: a jump-table slot that only the value-driven re-read finds is never judged as a tail call.
 * vd() starts with k = 0 and jumps through .LTV[k].  Slot 0 sets k = 2 and goes round again;
 * slot 2 is the entry of another function, target_fn.  When the table is first read, the
 * block that sets k = 2 is not parsed yet, so the bound is {0} and only slot 0 is read.
 * After that block is parsed, inspect_value_driven_jump_tables reads the table again with
 * the bound {0, 2} and adds the edge to target_fn: that edge should be a tail call.
 */
    .text
    .globl target_fn
    .hidden target_fn
    .type target_fn, @function
    .p2align 4, 0xcc
target_fn:
    movl $7, %eax
    ret
    .size target_fn, .-target_fn

    .globl vd
    .type vd, @function
    .p2align 4, 0xcc
vd:
    xorl %eax, %eax               /* k = 0 */
.Lloop:
    movl %eax, %eax
    leaq .LTV(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
.Lk0:
    movl $2, %eax                 /* k = 2: next time round, slot 2 */
    jmp .Lloop
.Lk1:
    movl $1, %eax                 /* slot 1: k is never 1 */
    ret
    .size vd, .-vd

    .section .rodata
    .p2align 2
.LTV:
    .long .Lk0 - .LTV, .Lk1 - .LTV, target_fn - .LTV
    .long 0x7fff0000              /* not a table entry: ends any scan */

    .section .note.GNU-stack, "", @progbits
