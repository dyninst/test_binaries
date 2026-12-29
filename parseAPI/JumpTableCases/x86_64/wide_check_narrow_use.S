/* #2766: two 64-bit checks, then the low byte as the index: cmpq $0x20,%rax;
 * ja; cmpq $0x10,%rax; jbe; movzbl %al,%edx. The check next to the jump bounds
 * %rax only from below; the one before it bounds it from above, so the index
 * is 0x11..0x20. The low byte alone is 0..0xff: that bound must not end the
 * analysis before it reaches the first check.
 *
 * wide_check_narrow_use(p): 64-entry table of 32-bit offsets.
 *
 * Expected CFG: exactly 16 targets, .Lh17 .. .Lh32. The other entries lead to
 * .Lx0 .. .Lx16 and .Lx33 .. .Lx63, code inside the function, so a read of
 * slots outside 0x11..0x20 shows as extra targets.
 */
    .text
    .globl wide_check_narrow_use
    .type wide_check_narrow_use, @function
    .p2align 4, 0xcc
wide_check_narrow_use:
    movq (%rdi), %rax
    cmpq $0x20, %rax
    ja .Ldef
    cmpq $0x10, %rax
    jbe .Ldef
    movzbl %al, %edx
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rdx,4), %r9
    addq %r8, %r9
    jmpq *%r9
.Lx0: movl $0x1000, %eax
    ret
.Lx1: movl $0x1001, %eax
    ret
.Lx2: movl $0x1002, %eax
    ret
.Lx3: movl $0x1003, %eax
    ret
.Lx4: movl $0x1004, %eax
    ret
.Lx5: movl $0x1005, %eax
    ret
.Lx6: movl $0x1006, %eax
    ret
.Lx7: movl $0x1007, %eax
    ret
.Lx8: movl $0x1008, %eax
    ret
.Lx9: movl $0x1009, %eax
    ret
.Lx10: movl $0x100a, %eax
    ret
.Lx11: movl $0x100b, %eax
    ret
.Lx12: movl $0x100c, %eax
    ret
.Lx13: movl $0x100d, %eax
    ret
.Lx14: movl $0x100e, %eax
    ret
.Lx15: movl $0x100f, %eax
    ret
.Lx16: movl $0x1010, %eax
    ret
.Lh17: movl $0x11, %eax
    ret
.Lh18: movl $0x12, %eax
    ret
.Lh19: movl $0x13, %eax
    ret
.Lh20: movl $0x14, %eax
    ret
.Lh21: movl $0x15, %eax
    ret
.Lh22: movl $0x16, %eax
    ret
.Lh23: movl $0x17, %eax
    ret
.Lh24: movl $0x18, %eax
    ret
.Lh25: movl $0x19, %eax
    ret
.Lh26: movl $0x1a, %eax
    ret
.Lh27: movl $0x1b, %eax
    ret
.Lh28: movl $0x1c, %eax
    ret
.Lh29: movl $0x1d, %eax
    ret
.Lh30: movl $0x1e, %eax
    ret
.Lh31: movl $0x1f, %eax
    ret
.Lh32: movl $0x20, %eax
    ret
.Lx33: movl $0x1021, %eax
    ret
.Lx34: movl $0x1022, %eax
    ret
.Lx35: movl $0x1023, %eax
    ret
.Lx36: movl $0x1024, %eax
    ret
.Lx37: movl $0x1025, %eax
    ret
.Lx38: movl $0x1026, %eax
    ret
.Lx39: movl $0x1027, %eax
    ret
.Lx40: movl $0x1028, %eax
    ret
.Lx41: movl $0x1029, %eax
    ret
.Lx42: movl $0x102a, %eax
    ret
.Lx43: movl $0x102b, %eax
    ret
.Lx44: movl $0x102c, %eax
    ret
.Lx45: movl $0x102d, %eax
    ret
.Lx46: movl $0x102e, %eax
    ret
.Lx47: movl $0x102f, %eax
    ret
.Lx48: movl $0x1030, %eax
    ret
.Lx49: movl $0x1031, %eax
    ret
.Lx50: movl $0x1032, %eax
    ret
.Lx51: movl $0x1033, %eax
    ret
.Lx52: movl $0x1034, %eax
    ret
.Lx53: movl $0x1035, %eax
    ret
.Lx54: movl $0x1036, %eax
    ret
.Lx55: movl $0x1037, %eax
    ret
.Lx56: movl $0x1038, %eax
    ret
.Lx57: movl $0x1039, %eax
    ret
.Lx58: movl $0x103a, %eax
    ret
.Lx59: movl $0x103b, %eax
    ret
.Lx60: movl $0x103c, %eax
    ret
.Lx61: movl $0x103d, %eax
    ret
.Lx62: movl $0x103e, %eax
    ret
.Lx63: movl $0x103f, %eax
    ret
.Ldef: movl $-1, %eax
    ret
    .size wide_check_narrow_use, .-wide_check_narrow_use

    .section .rodata
    .p2align 2
.Ltab:
    .long .Lx0-.Ltab                /* not an index of the jump */
    .long .Lx1-.Ltab                /* not an index of the jump */
    .long .Lx2-.Ltab                /* not an index of the jump */
    .long .Lx3-.Ltab                /* not an index of the jump */
    .long .Lx4-.Ltab                /* not an index of the jump */
    .long .Lx5-.Ltab                /* not an index of the jump */
    .long .Lx6-.Ltab                /* not an index of the jump */
    .long .Lx7-.Ltab                /* not an index of the jump */
    .long .Lx8-.Ltab                /* not an index of the jump */
    .long .Lx9-.Ltab                /* not an index of the jump */
    .long .Lx10-.Ltab                /* not an index of the jump */
    .long .Lx11-.Ltab                /* not an index of the jump */
    .long .Lx12-.Ltab                /* not an index of the jump */
    .long .Lx13-.Ltab                /* not an index of the jump */
    .long .Lx14-.Ltab                /* not an index of the jump */
    .long .Lx15-.Ltab                /* not an index of the jump */
    .long .Lx16-.Ltab                /* not an index of the jump */
    .long .Lh17-.Ltab
    .long .Lh18-.Ltab
    .long .Lh19-.Ltab
    .long .Lh20-.Ltab
    .long .Lh21-.Ltab
    .long .Lh22-.Ltab
    .long .Lh23-.Ltab
    .long .Lh24-.Ltab
    .long .Lh25-.Ltab
    .long .Lh26-.Ltab
    .long .Lh27-.Ltab
    .long .Lh28-.Ltab
    .long .Lh29-.Ltab
    .long .Lh30-.Ltab
    .long .Lh31-.Ltab
    .long .Lh32-.Ltab
    .long .Lx33-.Ltab                /* not an index of the jump */
    .long .Lx34-.Ltab                /* not an index of the jump */
    .long .Lx35-.Ltab                /* not an index of the jump */
    .long .Lx36-.Ltab                /* not an index of the jump */
    .long .Lx37-.Ltab                /* not an index of the jump */
    .long .Lx38-.Ltab                /* not an index of the jump */
    .long .Lx39-.Ltab                /* not an index of the jump */
    .long .Lx40-.Ltab                /* not an index of the jump */
    .long .Lx41-.Ltab                /* not an index of the jump */
    .long .Lx42-.Ltab                /* not an index of the jump */
    .long .Lx43-.Ltab                /* not an index of the jump */
    .long .Lx44-.Ltab                /* not an index of the jump */
    .long .Lx45-.Ltab                /* not an index of the jump */
    .long .Lx46-.Ltab                /* not an index of the jump */
    .long .Lx47-.Ltab                /* not an index of the jump */
    .long .Lx48-.Ltab                /* not an index of the jump */
    .long .Lx49-.Ltab                /* not an index of the jump */
    .long .Lx50-.Ltab                /* not an index of the jump */
    .long .Lx51-.Ltab                /* not an index of the jump */
    .long .Lx52-.Ltab                /* not an index of the jump */
    .long .Lx53-.Ltab                /* not an index of the jump */
    .long .Lx54-.Ltab                /* not an index of the jump */
    .long .Lx55-.Ltab                /* not an index of the jump */
    .long .Lx56-.Ltab                /* not an index of the jump */
    .long .Lx57-.Ltab                /* not an index of the jump */
    .long .Lx58-.Ltab                /* not an index of the jump */
    .long .Lx59-.Ltab                /* not an index of the jump */
    .long .Lx60-.Ltab                /* not an index of the jump */
    .long .Lx61-.Ltab                /* not an index of the jump */
    .long .Lx62-.Ltab                /* not an index of the jump */
    .long .Lx63-.Ltab                /* not an index of the jump */
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
