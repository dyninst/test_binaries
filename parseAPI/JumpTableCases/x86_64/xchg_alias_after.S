/* #2711: the bound check comes after the xchg and tests the original register: `mov %rdi,%rdx`, `xchg %rdx,%rcx`, check %rdi, index %rcx.
 *
 * xchg_alias_after(i, x): 14-entry table of 32-bit offsets (movslq/add form); a test of the
 * xchg's other output puts both of its assignments in the index slice.
 *
 * Expected CFG: exactly 14 targets, .Lh0 .. .Lh13: %rcx equals %rdi, checked <= 13.
 * The table is followed by two entries that lead to .Lx0 and .Lx1, code inside
 * the function, so a missing bound shows as extra targets.
 */
    .text
    .globl xchg_alias_after
    .type xchg_alias_after, @function
    .p2align 4, 0xcc
xchg_alias_after:
    movq %rdi, %rdx               /* rdx = i */
    movq %rsi, %rcx
    xchgq %rdx, %rcx              /* rcx = i, rdx = x */
    testq %rdx, %rdx
    je .Lzero
    cmpq $13, %rdi
    ja .Ldef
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
.Lh10: movl $0x2a, %eax
    ret
.Lh11: movl $0x2b, %eax
    ret
.Lh12: movl $0x2c, %eax
    ret
.Lh13: movl $0x2d, %eax
    ret
.Lx0: movl $0x70, %eax            /* after the table */
    ret
.Lx1: movl $0x71, %eax
    ret
.Ldef: movl $-1, %eax
    ret
.Lzero: xorl %eax, %eax
    ret
    .size xchg_alias_after, .-xchg_alias_after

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
    .long .Lx0-.Ltab                /* after the table */
    .long .Lx1-.Ltab
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
