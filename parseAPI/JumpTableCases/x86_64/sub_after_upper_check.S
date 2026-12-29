/* #2766: a byte checked only from above, then decreased in 32 bits and
 * zero-extended: cmpb $0x2d,%dil; ja; subl $0x21,%edi; movzbl %dil,%edi. The
 * compiler knows %dil is at least 0x21, so the index is 0..12; the values
 * below 0x21 would wrap to 0xdf..0xff and do not occur.
 *
 * sub_after_upper_check(c): 64-entry table of 32-bit offsets.
 *
 * Expected CFG: exactly 13 targets, .Lh0 .. .Lh12. The other entries lead to
 * .Lx13 .. .Lx63, code inside the function, so a read past the index range
 * shows as extra targets.
 */
    .text
    .globl sub_after_upper_check
    .type sub_after_upper_check, @function
    .p2align 4, 0xcc
sub_after_upper_check:
    cmpb $0x2d, %dil
    ja .Ldef
    subl $0x21, %edi
    movzbl %dil, %edi
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rdi,4), %r9
    addq %r8, %r9
    jmpq *%r9
.Lh0: movl $0x0, %eax
    ret
.Lh1: movl $0x1, %eax
    ret
.Lh2: movl $0x2, %eax
    ret
.Lh3: movl $0x3, %eax
    ret
.Lh4: movl $0x4, %eax
    ret
.Lh5: movl $0x5, %eax
    ret
.Lh6: movl $0x6, %eax
    ret
.Lh7: movl $0x7, %eax
    ret
.Lh8: movl $0x8, %eax
    ret
.Lh9: movl $0x9, %eax
    ret
.Lh10: movl $0xa, %eax
    ret
.Lh11: movl $0xb, %eax
    ret
.Lh12: movl $0xc, %eax
    ret
.Lx13: movl $0x100d, %eax
    ret
.Lx14: movl $0x100e, %eax
    ret
.Lx15: movl $0x100f, %eax
    ret
.Lx16: movl $0x1010, %eax
    ret
.Lx17: movl $0x1011, %eax
    ret
.Lx18: movl $0x1012, %eax
    ret
.Lx19: movl $0x1013, %eax
    ret
.Lx20: movl $0x1014, %eax
    ret
.Lx21: movl $0x1015, %eax
    ret
.Lx22: movl $0x1016, %eax
    ret
.Lx23: movl $0x1017, %eax
    ret
.Lx24: movl $0x1018, %eax
    ret
.Lx25: movl $0x1019, %eax
    ret
.Lx26: movl $0x101a, %eax
    ret
.Lx27: movl $0x101b, %eax
    ret
.Lx28: movl $0x101c, %eax
    ret
.Lx29: movl $0x101d, %eax
    ret
.Lx30: movl $0x101e, %eax
    ret
.Lx31: movl $0x101f, %eax
    ret
.Lx32: movl $0x1020, %eax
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
    .size sub_after_upper_check, .-sub_after_upper_check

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
    .long .Lx13-.Ltab                /* not an index of the jump */
    .long .Lx14-.Ltab                /* not an index of the jump */
    .long .Lx15-.Ltab                /* not an index of the jump */
    .long .Lx16-.Ltab                /* not an index of the jump */
    .long .Lx17-.Ltab                /* not an index of the jump */
    .long .Lx18-.Ltab                /* not an index of the jump */
    .long .Lx19-.Ltab                /* not an index of the jump */
    .long .Lx20-.Ltab                /* not an index of the jump */
    .long .Lx21-.Ltab                /* not an index of the jump */
    .long .Lx22-.Ltab                /* not an index of the jump */
    .long .Lx23-.Ltab                /* not an index of the jump */
    .long .Lx24-.Ltab                /* not an index of the jump */
    .long .Lx25-.Ltab                /* not an index of the jump */
    .long .Lx26-.Ltab                /* not an index of the jump */
    .long .Lx27-.Ltab                /* not an index of the jump */
    .long .Lx28-.Ltab                /* not an index of the jump */
    .long .Lx29-.Ltab                /* not an index of the jump */
    .long .Lx30-.Ltab                /* not an index of the jump */
    .long .Lx31-.Ltab                /* not an index of the jump */
    .long .Lx32-.Ltab                /* not an index of the jump */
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
