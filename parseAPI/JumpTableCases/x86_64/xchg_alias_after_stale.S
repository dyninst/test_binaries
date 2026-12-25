/* #2711: the bound check comes after the xchg, and the index is the register the xchg overwrote: `mov %rdi,%rdx`, `xchg %rdx,%rcx`, check %rdi, index %rdx.
 *
 * xchg_alias_after_stale(i, x): 15-entry table of 32-bit offsets (movslq/add form); a test of the
 * xchg's other output puts both of its assignments in the index slice.
 *
 * Expected CFG: the index %rdx is x, which nothing checks, so there is no bound:
 * 17 targets, .Lh0 .. .Lh14, .Lx0 and .Lx1. A bound of 15 from the check of i is unsound.
 * The table is followed by two entries that lead to .Lx0 and .Lx1, code inside
 * the function, so a missing bound shows as extra targets.
 */
    .text
    .globl xchg_alias_after_stale
    .type xchg_alias_after_stale, @function
    .p2align 4, 0xcc
xchg_alias_after_stale:
    movq %rdi, %rdx               /* rdx = i */
    movq %rsi, %rcx
    xchgq %rdx, %rcx              /* rcx = i, rdx = x: unchecked */
    testq %rcx, %rcx
    je .Lzero
    cmpq $14, %rdi
    ja .Ldef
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
.Lh7: movl $0x27, %eax
    ret
.Lh8: movl $0x28, %eax
    ret
.Lh9: movl $0x29, %eax
    ret
.Lh10: movl $0x2a, %eax
    ret
.Lh11: movl $0x2b, %eax
    ret
.Lh12: movl $0x2c, %eax
    ret
.Lh13: movl $0x2d, %eax
    ret
.Lh14: movl $0x2e, %eax
    ret
.Lx0: movl $0x70, %eax            /* after the table */
    ret
.Lx1: movl $0x71, %eax
    ret
.Ldef: movl $-1, %eax
    ret
.Lzero: xorl %eax, %eax
    ret
    .size xchg_alias_after_stale, .-xchg_alias_after_stale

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
    .long .Lh10-.Ltab
    .long .Lh11-.Ltab
    .long .Lh12-.Ltab
    .long .Lh13-.Ltab
    .long .Lh14-.Ltab
    .long .Lx0-.Ltab                /* after the table */
    .long .Lx1-.Ltab
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
