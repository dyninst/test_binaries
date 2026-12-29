/* #2766: a byte checked to 0..5 as unsigned, then sign-extended:
 * cmpb $5,%dil; ja; movsbl %dil,%eax. The values are below 0x80, so the sign
 * extension does not change them.
 *
 * sign_extended_byte_checked(c): 32-entry table of 32-bit offsets.
 *
 * Expected CFG: exactly 6 targets, .Lh0 .. .Lh5. The other entries lead to
 * .Lx6 .. .Lx31, code inside the function, so a read past the index range
 * shows as extra targets.
 */
    .text
    .globl sign_extended_byte_checked
    .type sign_extended_byte_checked, @function
    .p2align 4, 0xcc
sign_extended_byte_checked:
    cmpb $5, %dil
    ja .Ldef
    movsbl %dil, %eax
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rax,4), %r9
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
.Ldef: movl $-1, %eax
    ret
    .size sign_extended_byte_checked, .-sign_extended_byte_checked

    .section .rodata
    .p2align 2
.Ltab:
    .long .Lh0-.Ltab
    .long .Lh1-.Ltab
    .long .Lh2-.Ltab
    .long .Lh3-.Ltab
    .long .Lh4-.Ltab
    .long .Lh5-.Ltab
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
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
