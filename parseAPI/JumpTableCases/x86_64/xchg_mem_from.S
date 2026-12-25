/* #2706: a jump table whose index passes through an xchg: the checked index is stored in a stack slot and `xchg %rcx,-8(%rsp)` brings it into rcx.
 *
 * xchg_mem_from(i, x): bound check i <= 9, then the xchg, then a test of the xchg's other
 * output, so both of the xchg's assignments are in the index slice; then
 * jump through a 10-entry table of 32-bit offsets (movslq/add form).
 *
 * Expected CFG: the jump has exactly 10 targets, .Lh0 .. .Lh9. The table is
 * followed by two entries that lead to .Lx0 and .Lx1, code inside the function,
 * so a lost bound shows as extra targets.
 */
    .text
    .globl xchg_mem_from
    .type xchg_mem_from, @function
    .p2align 4, 0xcc
xchg_mem_from:
    cmpq $9, %rdi
    ja .Ldef
    movq %rdi, -8(%rsp)
    movq %rsi, %rcx
    xchgq -8(%rsp), %rcx           /* rcx = index, slot = rsi */
    cmpq $0, -8(%rsp)
    je .Lzero
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rcx,4), %r9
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
.Lh7: movl $0x27, %eax
    ret
.Lh8: movl $0x28, %eax
    ret
.Lh9: movl $0x29, %eax
    ret
.Lx0: movl $0x30, %eax            /* after the table: not reachable */
    ret
.Lx1: movl $0x31, %eax
    ret
.Ldef: movl $-1, %eax
    ret
.Lzero: xorl %eax, %eax
    ret
    .size xchg_mem_from, .-xchg_mem_from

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
    .long .Lh7-.Ltab
    .long .Lh8-.Ltab
    .long .Lh9-.Ltab
    .long .Lx0-.Ltab                /* after the table */
    .long .Lx1-.Ltab
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
