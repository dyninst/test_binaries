/* #2766: a byte checked only from below, then increased past the top of the
 * byte: cmpb $0x99,%cl; jbe; leal 0x66(%rcx),%edx; movzbl %dl,%edx. %cl is
 * 0x9a..0xff, and 0x66 more wraps in 8 bits to 0..0x65.
 *
 * lea_after_lower_check(c): 160-entry table of 32-bit offsets.
 *
 * Expected CFG: exactly 102 targets, .Lh0 .. .Lh101. The other entries lead to
 * .Lx102 .. .Lx159, code inside the function, so a read past the index range
 * shows as extra targets.
 */
    .text
    .globl lea_after_lower_check
    .type lea_after_lower_check, @function
    .p2align 4, 0xcc
lea_after_lower_check:
    cmpb $0x99, %cl
    jbe .Ldef
    leal 0x66(%rcx), %edx
    movzbl %dl, %edx
    leaq .Ltab(%rip), %r8
    movslq (%r8,%rdx,4), %r9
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
.Lh13: movl $0xd, %eax
    ret
.Lh14: movl $0xe, %eax
    ret
.Lh15: movl $0xf, %eax
    ret
.Lh16: movl $0x10, %eax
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
.Lh33: movl $0x21, %eax
    ret
.Lh34: movl $0x22, %eax
    ret
.Lh35: movl $0x23, %eax
    ret
.Lh36: movl $0x24, %eax
    ret
.Lh37: movl $0x25, %eax
    ret
.Lh38: movl $0x26, %eax
    ret
.Lh39: movl $0x27, %eax
    ret
.Lh40: movl $0x28, %eax
    ret
.Lh41: movl $0x29, %eax
    ret
.Lh42: movl $0x2a, %eax
    ret
.Lh43: movl $0x2b, %eax
    ret
.Lh44: movl $0x2c, %eax
    ret
.Lh45: movl $0x2d, %eax
    ret
.Lh46: movl $0x2e, %eax
    ret
.Lh47: movl $0x2f, %eax
    ret
.Lh48: movl $0x30, %eax
    ret
.Lh49: movl $0x31, %eax
    ret
.Lh50: movl $0x32, %eax
    ret
.Lh51: movl $0x33, %eax
    ret
.Lh52: movl $0x34, %eax
    ret
.Lh53: movl $0x35, %eax
    ret
.Lh54: movl $0x36, %eax
    ret
.Lh55: movl $0x37, %eax
    ret
.Lh56: movl $0x38, %eax
    ret
.Lh57: movl $0x39, %eax
    ret
.Lh58: movl $0x3a, %eax
    ret
.Lh59: movl $0x3b, %eax
    ret
.Lh60: movl $0x3c, %eax
    ret
.Lh61: movl $0x3d, %eax
    ret
.Lh62: movl $0x3e, %eax
    ret
.Lh63: movl $0x3f, %eax
    ret
.Lh64: movl $0x40, %eax
    ret
.Lh65: movl $0x41, %eax
    ret
.Lh66: movl $0x42, %eax
    ret
.Lh67: movl $0x43, %eax
    ret
.Lh68: movl $0x44, %eax
    ret
.Lh69: movl $0x45, %eax
    ret
.Lh70: movl $0x46, %eax
    ret
.Lh71: movl $0x47, %eax
    ret
.Lh72: movl $0x48, %eax
    ret
.Lh73: movl $0x49, %eax
    ret
.Lh74: movl $0x4a, %eax
    ret
.Lh75: movl $0x4b, %eax
    ret
.Lh76: movl $0x4c, %eax
    ret
.Lh77: movl $0x4d, %eax
    ret
.Lh78: movl $0x4e, %eax
    ret
.Lh79: movl $0x4f, %eax
    ret
.Lh80: movl $0x50, %eax
    ret
.Lh81: movl $0x51, %eax
    ret
.Lh82: movl $0x52, %eax
    ret
.Lh83: movl $0x53, %eax
    ret
.Lh84: movl $0x54, %eax
    ret
.Lh85: movl $0x55, %eax
    ret
.Lh86: movl $0x56, %eax
    ret
.Lh87: movl $0x57, %eax
    ret
.Lh88: movl $0x58, %eax
    ret
.Lh89: movl $0x59, %eax
    ret
.Lh90: movl $0x5a, %eax
    ret
.Lh91: movl $0x5b, %eax
    ret
.Lh92: movl $0x5c, %eax
    ret
.Lh93: movl $0x5d, %eax
    ret
.Lh94: movl $0x5e, %eax
    ret
.Lh95: movl $0x5f, %eax
    ret
.Lh96: movl $0x60, %eax
    ret
.Lh97: movl $0x61, %eax
    ret
.Lh98: movl $0x62, %eax
    ret
.Lh99: movl $0x63, %eax
    ret
.Lh100: movl $0x64, %eax
    ret
.Lh101: movl $0x65, %eax
    ret
.Lx102: movl $0x1066, %eax
    ret
.Lx103: movl $0x1067, %eax
    ret
.Lx104: movl $0x1068, %eax
    ret
.Lx105: movl $0x1069, %eax
    ret
.Lx106: movl $0x106a, %eax
    ret
.Lx107: movl $0x106b, %eax
    ret
.Lx108: movl $0x106c, %eax
    ret
.Lx109: movl $0x106d, %eax
    ret
.Lx110: movl $0x106e, %eax
    ret
.Lx111: movl $0x106f, %eax
    ret
.Lx112: movl $0x1070, %eax
    ret
.Lx113: movl $0x1071, %eax
    ret
.Lx114: movl $0x1072, %eax
    ret
.Lx115: movl $0x1073, %eax
    ret
.Lx116: movl $0x1074, %eax
    ret
.Lx117: movl $0x1075, %eax
    ret
.Lx118: movl $0x1076, %eax
    ret
.Lx119: movl $0x1077, %eax
    ret
.Lx120: movl $0x1078, %eax
    ret
.Lx121: movl $0x1079, %eax
    ret
.Lx122: movl $0x107a, %eax
    ret
.Lx123: movl $0x107b, %eax
    ret
.Lx124: movl $0x107c, %eax
    ret
.Lx125: movl $0x107d, %eax
    ret
.Lx126: movl $0x107e, %eax
    ret
.Lx127: movl $0x107f, %eax
    ret
.Lx128: movl $0x1080, %eax
    ret
.Lx129: movl $0x1081, %eax
    ret
.Lx130: movl $0x1082, %eax
    ret
.Lx131: movl $0x1083, %eax
    ret
.Lx132: movl $0x1084, %eax
    ret
.Lx133: movl $0x1085, %eax
    ret
.Lx134: movl $0x1086, %eax
    ret
.Lx135: movl $0x1087, %eax
    ret
.Lx136: movl $0x1088, %eax
    ret
.Lx137: movl $0x1089, %eax
    ret
.Lx138: movl $0x108a, %eax
    ret
.Lx139: movl $0x108b, %eax
    ret
.Lx140: movl $0x108c, %eax
    ret
.Lx141: movl $0x108d, %eax
    ret
.Lx142: movl $0x108e, %eax
    ret
.Lx143: movl $0x108f, %eax
    ret
.Lx144: movl $0x1090, %eax
    ret
.Lx145: movl $0x1091, %eax
    ret
.Lx146: movl $0x1092, %eax
    ret
.Lx147: movl $0x1093, %eax
    ret
.Lx148: movl $0x1094, %eax
    ret
.Lx149: movl $0x1095, %eax
    ret
.Lx150: movl $0x1096, %eax
    ret
.Lx151: movl $0x1097, %eax
    ret
.Lx152: movl $0x1098, %eax
    ret
.Lx153: movl $0x1099, %eax
    ret
.Lx154: movl $0x109a, %eax
    ret
.Lx155: movl $0x109b, %eax
    ret
.Lx156: movl $0x109c, %eax
    ret
.Lx157: movl $0x109d, %eax
    ret
.Lx158: movl $0x109e, %eax
    ret
.Lx159: movl $0x109f, %eax
    ret
.Ldef: movl $-1, %eax
    ret
    .size lea_after_lower_check, .-lea_after_lower_check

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
    .long .Lh15-.Ltab
    .long .Lh16-.Ltab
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
    .long .Lh33-.Ltab
    .long .Lh34-.Ltab
    .long .Lh35-.Ltab
    .long .Lh36-.Ltab
    .long .Lh37-.Ltab
    .long .Lh38-.Ltab
    .long .Lh39-.Ltab
    .long .Lh40-.Ltab
    .long .Lh41-.Ltab
    .long .Lh42-.Ltab
    .long .Lh43-.Ltab
    .long .Lh44-.Ltab
    .long .Lh45-.Ltab
    .long .Lh46-.Ltab
    .long .Lh47-.Ltab
    .long .Lh48-.Ltab
    .long .Lh49-.Ltab
    .long .Lh50-.Ltab
    .long .Lh51-.Ltab
    .long .Lh52-.Ltab
    .long .Lh53-.Ltab
    .long .Lh54-.Ltab
    .long .Lh55-.Ltab
    .long .Lh56-.Ltab
    .long .Lh57-.Ltab
    .long .Lh58-.Ltab
    .long .Lh59-.Ltab
    .long .Lh60-.Ltab
    .long .Lh61-.Ltab
    .long .Lh62-.Ltab
    .long .Lh63-.Ltab
    .long .Lh64-.Ltab
    .long .Lh65-.Ltab
    .long .Lh66-.Ltab
    .long .Lh67-.Ltab
    .long .Lh68-.Ltab
    .long .Lh69-.Ltab
    .long .Lh70-.Ltab
    .long .Lh71-.Ltab
    .long .Lh72-.Ltab
    .long .Lh73-.Ltab
    .long .Lh74-.Ltab
    .long .Lh75-.Ltab
    .long .Lh76-.Ltab
    .long .Lh77-.Ltab
    .long .Lh78-.Ltab
    .long .Lh79-.Ltab
    .long .Lh80-.Ltab
    .long .Lh81-.Ltab
    .long .Lh82-.Ltab
    .long .Lh83-.Ltab
    .long .Lh84-.Ltab
    .long .Lh85-.Ltab
    .long .Lh86-.Ltab
    .long .Lh87-.Ltab
    .long .Lh88-.Ltab
    .long .Lh89-.Ltab
    .long .Lh90-.Ltab
    .long .Lh91-.Ltab
    .long .Lh92-.Ltab
    .long .Lh93-.Ltab
    .long .Lh94-.Ltab
    .long .Lh95-.Ltab
    .long .Lh96-.Ltab
    .long .Lh97-.Ltab
    .long .Lh98-.Ltab
    .long .Lh99-.Ltab
    .long .Lh100-.Ltab
    .long .Lh101-.Ltab
    .long .Lx102-.Ltab                /* not an index of the jump */
    .long .Lx103-.Ltab                /* not an index of the jump */
    .long .Lx104-.Ltab                /* not an index of the jump */
    .long .Lx105-.Ltab                /* not an index of the jump */
    .long .Lx106-.Ltab                /* not an index of the jump */
    .long .Lx107-.Ltab                /* not an index of the jump */
    .long .Lx108-.Ltab                /* not an index of the jump */
    .long .Lx109-.Ltab                /* not an index of the jump */
    .long .Lx110-.Ltab                /* not an index of the jump */
    .long .Lx111-.Ltab                /* not an index of the jump */
    .long .Lx112-.Ltab                /* not an index of the jump */
    .long .Lx113-.Ltab                /* not an index of the jump */
    .long .Lx114-.Ltab                /* not an index of the jump */
    .long .Lx115-.Ltab                /* not an index of the jump */
    .long .Lx116-.Ltab                /* not an index of the jump */
    .long .Lx117-.Ltab                /* not an index of the jump */
    .long .Lx118-.Ltab                /* not an index of the jump */
    .long .Lx119-.Ltab                /* not an index of the jump */
    .long .Lx120-.Ltab                /* not an index of the jump */
    .long .Lx121-.Ltab                /* not an index of the jump */
    .long .Lx122-.Ltab                /* not an index of the jump */
    .long .Lx123-.Ltab                /* not an index of the jump */
    .long .Lx124-.Ltab                /* not an index of the jump */
    .long .Lx125-.Ltab                /* not an index of the jump */
    .long .Lx126-.Ltab                /* not an index of the jump */
    .long .Lx127-.Ltab                /* not an index of the jump */
    .long .Lx128-.Ltab                /* not an index of the jump */
    .long .Lx129-.Ltab                /* not an index of the jump */
    .long .Lx130-.Ltab                /* not an index of the jump */
    .long .Lx131-.Ltab                /* not an index of the jump */
    .long .Lx132-.Ltab                /* not an index of the jump */
    .long .Lx133-.Ltab                /* not an index of the jump */
    .long .Lx134-.Ltab                /* not an index of the jump */
    .long .Lx135-.Ltab                /* not an index of the jump */
    .long .Lx136-.Ltab                /* not an index of the jump */
    .long .Lx137-.Ltab                /* not an index of the jump */
    .long .Lx138-.Ltab                /* not an index of the jump */
    .long .Lx139-.Ltab                /* not an index of the jump */
    .long .Lx140-.Ltab                /* not an index of the jump */
    .long .Lx141-.Ltab                /* not an index of the jump */
    .long .Lx142-.Ltab                /* not an index of the jump */
    .long .Lx143-.Ltab                /* not an index of the jump */
    .long .Lx144-.Ltab                /* not an index of the jump */
    .long .Lx145-.Ltab                /* not an index of the jump */
    .long .Lx146-.Ltab                /* not an index of the jump */
    .long .Lx147-.Ltab                /* not an index of the jump */
    .long .Lx148-.Ltab                /* not an index of the jump */
    .long .Lx149-.Ltab                /* not an index of the jump */
    .long .Lx150-.Ltab                /* not an index of the jump */
    .long .Lx151-.Ltab                /* not an index of the jump */
    .long .Lx152-.Ltab                /* not an index of the jump */
    .long .Lx153-.Ltab                /* not an index of the jump */
    .long .Lx154-.Ltab                /* not an index of the jump */
    .long .Lx155-.Ltab                /* not an index of the jump */
    .long .Lx156-.Ltab                /* not an index of the jump */
    .long .Lx157-.Ltab                /* not an index of the jump */
    .long .Lx158-.Ltab                /* not an index of the jump */
    .long .Lx159-.Ltab                /* not an index of the jump */
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
