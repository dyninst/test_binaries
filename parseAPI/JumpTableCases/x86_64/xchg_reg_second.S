/* #2706: a jump table whose index passes through an xchg: `xchg %rdx,%rcx` (48 87 d1), the index arriving in the second operand.
 *
 * xchg_reg_second(i, x): bound check i <= 6, then the xchg, then a test of the xchg's OTHER
 * output, so both of the xchg's assignments are in the index slice; then
 * jump through a 7-entry table of 32-bit offsets (movslq/add form).
 *
 * Expected CFG: the jump has exactly 7 targets, .Lh0 .. .Lh6. The table is
 * followed by two entries that lead to .Lx0 and .Lx1, code inside the function,
 * so a lost bound shows as extra targets.
 */
    .text
    .globl xchg_reg_second
    .type xchg_reg_second, @function
    .p2align 4, 0xcc
xchg_reg_second:
    movq %rdi, %rcx
    cmpq $6, %rcx
    ja .Ldef
    movq %rsi, %rdx
    xchgq %rdx, %rcx               /* rdx = index, rcx = rsi */
    testq %rcx, %rcx
    je .Lzero
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rdx,4), %r9
    addq %r8, %r9
    jmpq *%r9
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
.Lx0: movl $0x30, %eax            /* after the table: not reachable */
    ret
.Lx1: movl $0x31, %eax
    ret
.Ldef: movl $-1, %eax
    ret
.Lzero: xorl %eax, %eax
    ret
    .size xchg_reg_second, .-xchg_reg_second

    .section .rodata
    .p2align 2
.Ltab:
    .long .Lh0-.Ltab
    .long .Lh1-.Ltab
    .long .Lh2-.Ltab
    .long .Lh3-.Ltab
    .long .Lh4-.Ltab
    .long .Lh5-.Ltab
    .long .Lh6-.Ltab
    .long .Lx0-.Ltab                /* after the table */
    .long .Lx1-.Ltab
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
