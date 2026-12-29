/* #2766: three jumps whose index is a byte, with their tables in the order
 * C, A, B, so that a read of one table that starts at the wrong slot lands in
 * another one.
 *
 * byte_add_sign_bit(p): table C, 256 entries. The index is a byte plus 0x80 in
 *   8 bits, as for a switch on a signed char with cases -128..127. Every slot is
 *   reachable.
 * byte_add_wraps(p): table A, 4 entries. The index is a byte plus 0x7e in 8 bits;
 *   the compiler knows the byte is 0x82..0x85, so the index is 0..3 and there is
 *   no range check.
 * byte_index(p): table B, 256 entries, indexed by a byte.
 *
 * Expected CFG: byte_add_sign_bit has exactly its 256 targets .Lc0 .. .Lc255,
 * byte_add_wraps its 4 targets .La0 .. .La3, byte_index its 256 targets
 * .Lb0 .. .Lb255. A read of A from slot 0x7e begins inside B, takes targets of
 * byte_index, and cuts B short at that slot. A read of C from slot -128 up to
 * 127 misses the slots 128..255.
 *
 * byte_add_wraps can be read without a bound; it then runs on into B until the
 * end of the jump tables is fixed at the start of B. B starts 16 bytes after A,
 * so an entry of B read with A's base leads 16 bytes before its own target.
 * The targets of byte_index are therefore 16 bytes apart, with 16 bytes of ret
 * before the first: such an entry leads to the target before it, or to a ret,
 * and never into the instructions that end in byte_index's jump. Otherwise the
 * jump could be reached that way first, without its table base, and be left
 * without targets, depending on the order of the parse.
 */
    .text
    .globl byte_add_sign_bit
    .type byte_add_sign_bit, @function
    .p2align 4, 0xcc
byte_add_sign_bit:
    movb (%rdi), %al
    addb $0x80, %al
    movzbl %al, %eax
    leaq .Ltab_c(%rip), %r8
    movslq (%r8,%rax,4), %r9
    addq %r8, %r9
    jmpq *%r9
.Lc0: movl $0x0, %eax
    ret
.Lc1: movl $0x1, %eax
    ret
.Lc2: movl $0x2, %eax
    ret
.Lc3: movl $0x3, %eax
    ret
.Lc4: movl $0x4, %eax
    ret
.Lc5: movl $0x5, %eax
    ret
.Lc6: movl $0x6, %eax
    ret
.Lc7: movl $0x7, %eax
    ret
.Lc8: movl $0x8, %eax
    ret
.Lc9: movl $0x9, %eax
    ret
.Lc10: movl $0xa, %eax
    ret
.Lc11: movl $0xb, %eax
    ret
.Lc12: movl $0xc, %eax
    ret
.Lc13: movl $0xd, %eax
    ret
.Lc14: movl $0xe, %eax
    ret
.Lc15: movl $0xf, %eax
    ret
.Lc16: movl $0x10, %eax
    ret
.Lc17: movl $0x11, %eax
    ret
.Lc18: movl $0x12, %eax
    ret
.Lc19: movl $0x13, %eax
    ret
.Lc20: movl $0x14, %eax
    ret
.Lc21: movl $0x15, %eax
    ret
.Lc22: movl $0x16, %eax
    ret
.Lc23: movl $0x17, %eax
    ret
.Lc24: movl $0x18, %eax
    ret
.Lc25: movl $0x19, %eax
    ret
.Lc26: movl $0x1a, %eax
    ret
.Lc27: movl $0x1b, %eax
    ret
.Lc28: movl $0x1c, %eax
    ret
.Lc29: movl $0x1d, %eax
    ret
.Lc30: movl $0x1e, %eax
    ret
.Lc31: movl $0x1f, %eax
    ret
.Lc32: movl $0x20, %eax
    ret
.Lc33: movl $0x21, %eax
    ret
.Lc34: movl $0x22, %eax
    ret
.Lc35: movl $0x23, %eax
    ret
.Lc36: movl $0x24, %eax
    ret
.Lc37: movl $0x25, %eax
    ret
.Lc38: movl $0x26, %eax
    ret
.Lc39: movl $0x27, %eax
    ret
.Lc40: movl $0x28, %eax
    ret
.Lc41: movl $0x29, %eax
    ret
.Lc42: movl $0x2a, %eax
    ret
.Lc43: movl $0x2b, %eax
    ret
.Lc44: movl $0x2c, %eax
    ret
.Lc45: movl $0x2d, %eax
    ret
.Lc46: movl $0x2e, %eax
    ret
.Lc47: movl $0x2f, %eax
    ret
.Lc48: movl $0x30, %eax
    ret
.Lc49: movl $0x31, %eax
    ret
.Lc50: movl $0x32, %eax
    ret
.Lc51: movl $0x33, %eax
    ret
.Lc52: movl $0x34, %eax
    ret
.Lc53: movl $0x35, %eax
    ret
.Lc54: movl $0x36, %eax
    ret
.Lc55: movl $0x37, %eax
    ret
.Lc56: movl $0x38, %eax
    ret
.Lc57: movl $0x39, %eax
    ret
.Lc58: movl $0x3a, %eax
    ret
.Lc59: movl $0x3b, %eax
    ret
.Lc60: movl $0x3c, %eax
    ret
.Lc61: movl $0x3d, %eax
    ret
.Lc62: movl $0x3e, %eax
    ret
.Lc63: movl $0x3f, %eax
    ret
.Lc64: movl $0x40, %eax
    ret
.Lc65: movl $0x41, %eax
    ret
.Lc66: movl $0x42, %eax
    ret
.Lc67: movl $0x43, %eax
    ret
.Lc68: movl $0x44, %eax
    ret
.Lc69: movl $0x45, %eax
    ret
.Lc70: movl $0x46, %eax
    ret
.Lc71: movl $0x47, %eax
    ret
.Lc72: movl $0x48, %eax
    ret
.Lc73: movl $0x49, %eax
    ret
.Lc74: movl $0x4a, %eax
    ret
.Lc75: movl $0x4b, %eax
    ret
.Lc76: movl $0x4c, %eax
    ret
.Lc77: movl $0x4d, %eax
    ret
.Lc78: movl $0x4e, %eax
    ret
.Lc79: movl $0x4f, %eax
    ret
.Lc80: movl $0x50, %eax
    ret
.Lc81: movl $0x51, %eax
    ret
.Lc82: movl $0x52, %eax
    ret
.Lc83: movl $0x53, %eax
    ret
.Lc84: movl $0x54, %eax
    ret
.Lc85: movl $0x55, %eax
    ret
.Lc86: movl $0x56, %eax
    ret
.Lc87: movl $0x57, %eax
    ret
.Lc88: movl $0x58, %eax
    ret
.Lc89: movl $0x59, %eax
    ret
.Lc90: movl $0x5a, %eax
    ret
.Lc91: movl $0x5b, %eax
    ret
.Lc92: movl $0x5c, %eax
    ret
.Lc93: movl $0x5d, %eax
    ret
.Lc94: movl $0x5e, %eax
    ret
.Lc95: movl $0x5f, %eax
    ret
.Lc96: movl $0x60, %eax
    ret
.Lc97: movl $0x61, %eax
    ret
.Lc98: movl $0x62, %eax
    ret
.Lc99: movl $0x63, %eax
    ret
.Lc100: movl $0x64, %eax
    ret
.Lc101: movl $0x65, %eax
    ret
.Lc102: movl $0x66, %eax
    ret
.Lc103: movl $0x67, %eax
    ret
.Lc104: movl $0x68, %eax
    ret
.Lc105: movl $0x69, %eax
    ret
.Lc106: movl $0x6a, %eax
    ret
.Lc107: movl $0x6b, %eax
    ret
.Lc108: movl $0x6c, %eax
    ret
.Lc109: movl $0x6d, %eax
    ret
.Lc110: movl $0x6e, %eax
    ret
.Lc111: movl $0x6f, %eax
    ret
.Lc112: movl $0x70, %eax
    ret
.Lc113: movl $0x71, %eax
    ret
.Lc114: movl $0x72, %eax
    ret
.Lc115: movl $0x73, %eax
    ret
.Lc116: movl $0x74, %eax
    ret
.Lc117: movl $0x75, %eax
    ret
.Lc118: movl $0x76, %eax
    ret
.Lc119: movl $0x77, %eax
    ret
.Lc120: movl $0x78, %eax
    ret
.Lc121: movl $0x79, %eax
    ret
.Lc122: movl $0x7a, %eax
    ret
.Lc123: movl $0x7b, %eax
    ret
.Lc124: movl $0x7c, %eax
    ret
.Lc125: movl $0x7d, %eax
    ret
.Lc126: movl $0x7e, %eax
    ret
.Lc127: movl $0x7f, %eax
    ret
.Lc128: movl $0x80, %eax
    ret
.Lc129: movl $0x81, %eax
    ret
.Lc130: movl $0x82, %eax
    ret
.Lc131: movl $0x83, %eax
    ret
.Lc132: movl $0x84, %eax
    ret
.Lc133: movl $0x85, %eax
    ret
.Lc134: movl $0x86, %eax
    ret
.Lc135: movl $0x87, %eax
    ret
.Lc136: movl $0x88, %eax
    ret
.Lc137: movl $0x89, %eax
    ret
.Lc138: movl $0x8a, %eax
    ret
.Lc139: movl $0x8b, %eax
    ret
.Lc140: movl $0x8c, %eax
    ret
.Lc141: movl $0x8d, %eax
    ret
.Lc142: movl $0x8e, %eax
    ret
.Lc143: movl $0x8f, %eax
    ret
.Lc144: movl $0x90, %eax
    ret
.Lc145: movl $0x91, %eax
    ret
.Lc146: movl $0x92, %eax
    ret
.Lc147: movl $0x93, %eax
    ret
.Lc148: movl $0x94, %eax
    ret
.Lc149: movl $0x95, %eax
    ret
.Lc150: movl $0x96, %eax
    ret
.Lc151: movl $0x97, %eax
    ret
.Lc152: movl $0x98, %eax
    ret
.Lc153: movl $0x99, %eax
    ret
.Lc154: movl $0x9a, %eax
    ret
.Lc155: movl $0x9b, %eax
    ret
.Lc156: movl $0x9c, %eax
    ret
.Lc157: movl $0x9d, %eax
    ret
.Lc158: movl $0x9e, %eax
    ret
.Lc159: movl $0x9f, %eax
    ret
.Lc160: movl $0xa0, %eax
    ret
.Lc161: movl $0xa1, %eax
    ret
.Lc162: movl $0xa2, %eax
    ret
.Lc163: movl $0xa3, %eax
    ret
.Lc164: movl $0xa4, %eax
    ret
.Lc165: movl $0xa5, %eax
    ret
.Lc166: movl $0xa6, %eax
    ret
.Lc167: movl $0xa7, %eax
    ret
.Lc168: movl $0xa8, %eax
    ret
.Lc169: movl $0xa9, %eax
    ret
.Lc170: movl $0xaa, %eax
    ret
.Lc171: movl $0xab, %eax
    ret
.Lc172: movl $0xac, %eax
    ret
.Lc173: movl $0xad, %eax
    ret
.Lc174: movl $0xae, %eax
    ret
.Lc175: movl $0xaf, %eax
    ret
.Lc176: movl $0xb0, %eax
    ret
.Lc177: movl $0xb1, %eax
    ret
.Lc178: movl $0xb2, %eax
    ret
.Lc179: movl $0xb3, %eax
    ret
.Lc180: movl $0xb4, %eax
    ret
.Lc181: movl $0xb5, %eax
    ret
.Lc182: movl $0xb6, %eax
    ret
.Lc183: movl $0xb7, %eax
    ret
.Lc184: movl $0xb8, %eax
    ret
.Lc185: movl $0xb9, %eax
    ret
.Lc186: movl $0xba, %eax
    ret
.Lc187: movl $0xbb, %eax
    ret
.Lc188: movl $0xbc, %eax
    ret
.Lc189: movl $0xbd, %eax
    ret
.Lc190: movl $0xbe, %eax
    ret
.Lc191: movl $0xbf, %eax
    ret
.Lc192: movl $0xc0, %eax
    ret
.Lc193: movl $0xc1, %eax
    ret
.Lc194: movl $0xc2, %eax
    ret
.Lc195: movl $0xc3, %eax
    ret
.Lc196: movl $0xc4, %eax
    ret
.Lc197: movl $0xc5, %eax
    ret
.Lc198: movl $0xc6, %eax
    ret
.Lc199: movl $0xc7, %eax
    ret
.Lc200: movl $0xc8, %eax
    ret
.Lc201: movl $0xc9, %eax
    ret
.Lc202: movl $0xca, %eax
    ret
.Lc203: movl $0xcb, %eax
    ret
.Lc204: movl $0xcc, %eax
    ret
.Lc205: movl $0xcd, %eax
    ret
.Lc206: movl $0xce, %eax
    ret
.Lc207: movl $0xcf, %eax
    ret
.Lc208: movl $0xd0, %eax
    ret
.Lc209: movl $0xd1, %eax
    ret
.Lc210: movl $0xd2, %eax
    ret
.Lc211: movl $0xd3, %eax
    ret
.Lc212: movl $0xd4, %eax
    ret
.Lc213: movl $0xd5, %eax
    ret
.Lc214: movl $0xd6, %eax
    ret
.Lc215: movl $0xd7, %eax
    ret
.Lc216: movl $0xd8, %eax
    ret
.Lc217: movl $0xd9, %eax
    ret
.Lc218: movl $0xda, %eax
    ret
.Lc219: movl $0xdb, %eax
    ret
.Lc220: movl $0xdc, %eax
    ret
.Lc221: movl $0xdd, %eax
    ret
.Lc222: movl $0xde, %eax
    ret
.Lc223: movl $0xdf, %eax
    ret
.Lc224: movl $0xe0, %eax
    ret
.Lc225: movl $0xe1, %eax
    ret
.Lc226: movl $0xe2, %eax
    ret
.Lc227: movl $0xe3, %eax
    ret
.Lc228: movl $0xe4, %eax
    ret
.Lc229: movl $0xe5, %eax
    ret
.Lc230: movl $0xe6, %eax
    ret
.Lc231: movl $0xe7, %eax
    ret
.Lc232: movl $0xe8, %eax
    ret
.Lc233: movl $0xe9, %eax
    ret
.Lc234: movl $0xea, %eax
    ret
.Lc235: movl $0xeb, %eax
    ret
.Lc236: movl $0xec, %eax
    ret
.Lc237: movl $0xed, %eax
    ret
.Lc238: movl $0xee, %eax
    ret
.Lc239: movl $0xef, %eax
    ret
.Lc240: movl $0xf0, %eax
    ret
.Lc241: movl $0xf1, %eax
    ret
.Lc242: movl $0xf2, %eax
    ret
.Lc243: movl $0xf3, %eax
    ret
.Lc244: movl $0xf4, %eax
    ret
.Lc245: movl $0xf5, %eax
    ret
.Lc246: movl $0xf6, %eax
    ret
.Lc247: movl $0xf7, %eax
    ret
.Lc248: movl $0xf8, %eax
    ret
.Lc249: movl $0xf9, %eax
    ret
.Lc250: movl $0xfa, %eax
    ret
.Lc251: movl $0xfb, %eax
    ret
.Lc252: movl $0xfc, %eax
    ret
.Lc253: movl $0xfd, %eax
    ret
.Lc254: movl $0xfe, %eax
    ret
.Lc255: movl $0xff, %eax
    ret
    .size byte_add_sign_bit, .-byte_add_sign_bit

    .text
    .globl byte_add_wraps
    .type byte_add_wraps, @function
    .p2align 4, 0xcc
byte_add_wraps:
    movb (%rdi), %bl
    addb $0x7e, %bl
    movzbl %bl, %ebx
    leaq .Ltab_a(%rip), %r8
    movslq (%r8,%rbx,4), %r9
    addq %r8, %r9
    jmpq *%r9
.La0: movl $0x100, %eax
    ret
.La1: movl $0x101, %eax
    ret
.La2: movl $0x102, %eax
    ret
.La3: movl $0x103, %eax
    ret
    .size byte_add_wraps, .-byte_add_wraps

    .text
    .globl byte_index
    .type byte_index, @function
    .p2align 4, 0xcc
byte_index:
    movzbl (%rdi), %eax
    leaq .Ltab_b(%rip), %r8
    movslq (%r8,%rax,4), %r9
    addq %r8, %r9
    jmpq *%r9
    .p2align 4, 0xc3
    .fill 16, 1, 0xc3
    .p2align 4, 0xcc
.Lb0: movl $0x200, %eax
    ret
    .p2align 4, 0xcc
.Lb1: movl $0x201, %eax
    ret
    .p2align 4, 0xcc
.Lb2: movl $0x202, %eax
    ret
    .p2align 4, 0xcc
.Lb3: movl $0x203, %eax
    ret
    .p2align 4, 0xcc
.Lb4: movl $0x204, %eax
    ret
    .p2align 4, 0xcc
.Lb5: movl $0x205, %eax
    ret
    .p2align 4, 0xcc
.Lb6: movl $0x206, %eax
    ret
    .p2align 4, 0xcc
.Lb7: movl $0x207, %eax
    ret
    .p2align 4, 0xcc
.Lb8: movl $0x208, %eax
    ret
    .p2align 4, 0xcc
.Lb9: movl $0x209, %eax
    ret
    .p2align 4, 0xcc
.Lb10: movl $0x20a, %eax
    ret
    .p2align 4, 0xcc
.Lb11: movl $0x20b, %eax
    ret
    .p2align 4, 0xcc
.Lb12: movl $0x20c, %eax
    ret
    .p2align 4, 0xcc
.Lb13: movl $0x20d, %eax
    ret
    .p2align 4, 0xcc
.Lb14: movl $0x20e, %eax
    ret
    .p2align 4, 0xcc
.Lb15: movl $0x20f, %eax
    ret
    .p2align 4, 0xcc
.Lb16: movl $0x210, %eax
    ret
    .p2align 4, 0xcc
.Lb17: movl $0x211, %eax
    ret
    .p2align 4, 0xcc
.Lb18: movl $0x212, %eax
    ret
    .p2align 4, 0xcc
.Lb19: movl $0x213, %eax
    ret
    .p2align 4, 0xcc
.Lb20: movl $0x214, %eax
    ret
    .p2align 4, 0xcc
.Lb21: movl $0x215, %eax
    ret
    .p2align 4, 0xcc
.Lb22: movl $0x216, %eax
    ret
    .p2align 4, 0xcc
.Lb23: movl $0x217, %eax
    ret
    .p2align 4, 0xcc
.Lb24: movl $0x218, %eax
    ret
    .p2align 4, 0xcc
.Lb25: movl $0x219, %eax
    ret
    .p2align 4, 0xcc
.Lb26: movl $0x21a, %eax
    ret
    .p2align 4, 0xcc
.Lb27: movl $0x21b, %eax
    ret
    .p2align 4, 0xcc
.Lb28: movl $0x21c, %eax
    ret
    .p2align 4, 0xcc
.Lb29: movl $0x21d, %eax
    ret
    .p2align 4, 0xcc
.Lb30: movl $0x21e, %eax
    ret
    .p2align 4, 0xcc
.Lb31: movl $0x21f, %eax
    ret
    .p2align 4, 0xcc
.Lb32: movl $0x220, %eax
    ret
    .p2align 4, 0xcc
.Lb33: movl $0x221, %eax
    ret
    .p2align 4, 0xcc
.Lb34: movl $0x222, %eax
    ret
    .p2align 4, 0xcc
.Lb35: movl $0x223, %eax
    ret
    .p2align 4, 0xcc
.Lb36: movl $0x224, %eax
    ret
    .p2align 4, 0xcc
.Lb37: movl $0x225, %eax
    ret
    .p2align 4, 0xcc
.Lb38: movl $0x226, %eax
    ret
    .p2align 4, 0xcc
.Lb39: movl $0x227, %eax
    ret
    .p2align 4, 0xcc
.Lb40: movl $0x228, %eax
    ret
    .p2align 4, 0xcc
.Lb41: movl $0x229, %eax
    ret
    .p2align 4, 0xcc
.Lb42: movl $0x22a, %eax
    ret
    .p2align 4, 0xcc
.Lb43: movl $0x22b, %eax
    ret
    .p2align 4, 0xcc
.Lb44: movl $0x22c, %eax
    ret
    .p2align 4, 0xcc
.Lb45: movl $0x22d, %eax
    ret
    .p2align 4, 0xcc
.Lb46: movl $0x22e, %eax
    ret
    .p2align 4, 0xcc
.Lb47: movl $0x22f, %eax
    ret
    .p2align 4, 0xcc
.Lb48: movl $0x230, %eax
    ret
    .p2align 4, 0xcc
.Lb49: movl $0x231, %eax
    ret
    .p2align 4, 0xcc
.Lb50: movl $0x232, %eax
    ret
    .p2align 4, 0xcc
.Lb51: movl $0x233, %eax
    ret
    .p2align 4, 0xcc
.Lb52: movl $0x234, %eax
    ret
    .p2align 4, 0xcc
.Lb53: movl $0x235, %eax
    ret
    .p2align 4, 0xcc
.Lb54: movl $0x236, %eax
    ret
    .p2align 4, 0xcc
.Lb55: movl $0x237, %eax
    ret
    .p2align 4, 0xcc
.Lb56: movl $0x238, %eax
    ret
    .p2align 4, 0xcc
.Lb57: movl $0x239, %eax
    ret
    .p2align 4, 0xcc
.Lb58: movl $0x23a, %eax
    ret
    .p2align 4, 0xcc
.Lb59: movl $0x23b, %eax
    ret
    .p2align 4, 0xcc
.Lb60: movl $0x23c, %eax
    ret
    .p2align 4, 0xcc
.Lb61: movl $0x23d, %eax
    ret
    .p2align 4, 0xcc
.Lb62: movl $0x23e, %eax
    ret
    .p2align 4, 0xcc
.Lb63: movl $0x23f, %eax
    ret
    .p2align 4, 0xcc
.Lb64: movl $0x240, %eax
    ret
    .p2align 4, 0xcc
.Lb65: movl $0x241, %eax
    ret
    .p2align 4, 0xcc
.Lb66: movl $0x242, %eax
    ret
    .p2align 4, 0xcc
.Lb67: movl $0x243, %eax
    ret
    .p2align 4, 0xcc
.Lb68: movl $0x244, %eax
    ret
    .p2align 4, 0xcc
.Lb69: movl $0x245, %eax
    ret
    .p2align 4, 0xcc
.Lb70: movl $0x246, %eax
    ret
    .p2align 4, 0xcc
.Lb71: movl $0x247, %eax
    ret
    .p2align 4, 0xcc
.Lb72: movl $0x248, %eax
    ret
    .p2align 4, 0xcc
.Lb73: movl $0x249, %eax
    ret
    .p2align 4, 0xcc
.Lb74: movl $0x24a, %eax
    ret
    .p2align 4, 0xcc
.Lb75: movl $0x24b, %eax
    ret
    .p2align 4, 0xcc
.Lb76: movl $0x24c, %eax
    ret
    .p2align 4, 0xcc
.Lb77: movl $0x24d, %eax
    ret
    .p2align 4, 0xcc
.Lb78: movl $0x24e, %eax
    ret
    .p2align 4, 0xcc
.Lb79: movl $0x24f, %eax
    ret
    .p2align 4, 0xcc
.Lb80: movl $0x250, %eax
    ret
    .p2align 4, 0xcc
.Lb81: movl $0x251, %eax
    ret
    .p2align 4, 0xcc
.Lb82: movl $0x252, %eax
    ret
    .p2align 4, 0xcc
.Lb83: movl $0x253, %eax
    ret
    .p2align 4, 0xcc
.Lb84: movl $0x254, %eax
    ret
    .p2align 4, 0xcc
.Lb85: movl $0x255, %eax
    ret
    .p2align 4, 0xcc
.Lb86: movl $0x256, %eax
    ret
    .p2align 4, 0xcc
.Lb87: movl $0x257, %eax
    ret
    .p2align 4, 0xcc
.Lb88: movl $0x258, %eax
    ret
    .p2align 4, 0xcc
.Lb89: movl $0x259, %eax
    ret
    .p2align 4, 0xcc
.Lb90: movl $0x25a, %eax
    ret
    .p2align 4, 0xcc
.Lb91: movl $0x25b, %eax
    ret
    .p2align 4, 0xcc
.Lb92: movl $0x25c, %eax
    ret
    .p2align 4, 0xcc
.Lb93: movl $0x25d, %eax
    ret
    .p2align 4, 0xcc
.Lb94: movl $0x25e, %eax
    ret
    .p2align 4, 0xcc
.Lb95: movl $0x25f, %eax
    ret
    .p2align 4, 0xcc
.Lb96: movl $0x260, %eax
    ret
    .p2align 4, 0xcc
.Lb97: movl $0x261, %eax
    ret
    .p2align 4, 0xcc
.Lb98: movl $0x262, %eax
    ret
    .p2align 4, 0xcc
.Lb99: movl $0x263, %eax
    ret
    .p2align 4, 0xcc
.Lb100: movl $0x264, %eax
    ret
    .p2align 4, 0xcc
.Lb101: movl $0x265, %eax
    ret
    .p2align 4, 0xcc
.Lb102: movl $0x266, %eax
    ret
    .p2align 4, 0xcc
.Lb103: movl $0x267, %eax
    ret
    .p2align 4, 0xcc
.Lb104: movl $0x268, %eax
    ret
    .p2align 4, 0xcc
.Lb105: movl $0x269, %eax
    ret
    .p2align 4, 0xcc
.Lb106: movl $0x26a, %eax
    ret
    .p2align 4, 0xcc
.Lb107: movl $0x26b, %eax
    ret
    .p2align 4, 0xcc
.Lb108: movl $0x26c, %eax
    ret
    .p2align 4, 0xcc
.Lb109: movl $0x26d, %eax
    ret
    .p2align 4, 0xcc
.Lb110: movl $0x26e, %eax
    ret
    .p2align 4, 0xcc
.Lb111: movl $0x26f, %eax
    ret
    .p2align 4, 0xcc
.Lb112: movl $0x270, %eax
    ret
    .p2align 4, 0xcc
.Lb113: movl $0x271, %eax
    ret
    .p2align 4, 0xcc
.Lb114: movl $0x272, %eax
    ret
    .p2align 4, 0xcc
.Lb115: movl $0x273, %eax
    ret
    .p2align 4, 0xcc
.Lb116: movl $0x274, %eax
    ret
    .p2align 4, 0xcc
.Lb117: movl $0x275, %eax
    ret
    .p2align 4, 0xcc
.Lb118: movl $0x276, %eax
    ret
    .p2align 4, 0xcc
.Lb119: movl $0x277, %eax
    ret
    .p2align 4, 0xcc
.Lb120: movl $0x278, %eax
    ret
    .p2align 4, 0xcc
.Lb121: movl $0x279, %eax
    ret
    .p2align 4, 0xcc
.Lb122: movl $0x27a, %eax
    ret
    .p2align 4, 0xcc
.Lb123: movl $0x27b, %eax
    ret
    .p2align 4, 0xcc
.Lb124: movl $0x27c, %eax
    ret
    .p2align 4, 0xcc
.Lb125: movl $0x27d, %eax
    ret
    .p2align 4, 0xcc
.Lb126: movl $0x27e, %eax
    ret
    .p2align 4, 0xcc
.Lb127: movl $0x27f, %eax
    ret
    .p2align 4, 0xcc
.Lb128: movl $0x280, %eax
    ret
    .p2align 4, 0xcc
.Lb129: movl $0x281, %eax
    ret
    .p2align 4, 0xcc
.Lb130: movl $0x282, %eax
    ret
    .p2align 4, 0xcc
.Lb131: movl $0x283, %eax
    ret
    .p2align 4, 0xcc
.Lb132: movl $0x284, %eax
    ret
    .p2align 4, 0xcc
.Lb133: movl $0x285, %eax
    ret
    .p2align 4, 0xcc
.Lb134: movl $0x286, %eax
    ret
    .p2align 4, 0xcc
.Lb135: movl $0x287, %eax
    ret
    .p2align 4, 0xcc
.Lb136: movl $0x288, %eax
    ret
    .p2align 4, 0xcc
.Lb137: movl $0x289, %eax
    ret
    .p2align 4, 0xcc
.Lb138: movl $0x28a, %eax
    ret
    .p2align 4, 0xcc
.Lb139: movl $0x28b, %eax
    ret
    .p2align 4, 0xcc
.Lb140: movl $0x28c, %eax
    ret
    .p2align 4, 0xcc
.Lb141: movl $0x28d, %eax
    ret
    .p2align 4, 0xcc
.Lb142: movl $0x28e, %eax
    ret
    .p2align 4, 0xcc
.Lb143: movl $0x28f, %eax
    ret
    .p2align 4, 0xcc
.Lb144: movl $0x290, %eax
    ret
    .p2align 4, 0xcc
.Lb145: movl $0x291, %eax
    ret
    .p2align 4, 0xcc
.Lb146: movl $0x292, %eax
    ret
    .p2align 4, 0xcc
.Lb147: movl $0x293, %eax
    ret
    .p2align 4, 0xcc
.Lb148: movl $0x294, %eax
    ret
    .p2align 4, 0xcc
.Lb149: movl $0x295, %eax
    ret
    .p2align 4, 0xcc
.Lb150: movl $0x296, %eax
    ret
    .p2align 4, 0xcc
.Lb151: movl $0x297, %eax
    ret
    .p2align 4, 0xcc
.Lb152: movl $0x298, %eax
    ret
    .p2align 4, 0xcc
.Lb153: movl $0x299, %eax
    ret
    .p2align 4, 0xcc
.Lb154: movl $0x29a, %eax
    ret
    .p2align 4, 0xcc
.Lb155: movl $0x29b, %eax
    ret
    .p2align 4, 0xcc
.Lb156: movl $0x29c, %eax
    ret
    .p2align 4, 0xcc
.Lb157: movl $0x29d, %eax
    ret
    .p2align 4, 0xcc
.Lb158: movl $0x29e, %eax
    ret
    .p2align 4, 0xcc
.Lb159: movl $0x29f, %eax
    ret
    .p2align 4, 0xcc
.Lb160: movl $0x2a0, %eax
    ret
    .p2align 4, 0xcc
.Lb161: movl $0x2a1, %eax
    ret
    .p2align 4, 0xcc
.Lb162: movl $0x2a2, %eax
    ret
    .p2align 4, 0xcc
.Lb163: movl $0x2a3, %eax
    ret
    .p2align 4, 0xcc
.Lb164: movl $0x2a4, %eax
    ret
    .p2align 4, 0xcc
.Lb165: movl $0x2a5, %eax
    ret
    .p2align 4, 0xcc
.Lb166: movl $0x2a6, %eax
    ret
    .p2align 4, 0xcc
.Lb167: movl $0x2a7, %eax
    ret
    .p2align 4, 0xcc
.Lb168: movl $0x2a8, %eax
    ret
    .p2align 4, 0xcc
.Lb169: movl $0x2a9, %eax
    ret
    .p2align 4, 0xcc
.Lb170: movl $0x2aa, %eax
    ret
    .p2align 4, 0xcc
.Lb171: movl $0x2ab, %eax
    ret
    .p2align 4, 0xcc
.Lb172: movl $0x2ac, %eax
    ret
    .p2align 4, 0xcc
.Lb173: movl $0x2ad, %eax
    ret
    .p2align 4, 0xcc
.Lb174: movl $0x2ae, %eax
    ret
    .p2align 4, 0xcc
.Lb175: movl $0x2af, %eax
    ret
    .p2align 4, 0xcc
.Lb176: movl $0x2b0, %eax
    ret
    .p2align 4, 0xcc
.Lb177: movl $0x2b1, %eax
    ret
    .p2align 4, 0xcc
.Lb178: movl $0x2b2, %eax
    ret
    .p2align 4, 0xcc
.Lb179: movl $0x2b3, %eax
    ret
    .p2align 4, 0xcc
.Lb180: movl $0x2b4, %eax
    ret
    .p2align 4, 0xcc
.Lb181: movl $0x2b5, %eax
    ret
    .p2align 4, 0xcc
.Lb182: movl $0x2b6, %eax
    ret
    .p2align 4, 0xcc
.Lb183: movl $0x2b7, %eax
    ret
    .p2align 4, 0xcc
.Lb184: movl $0x2b8, %eax
    ret
    .p2align 4, 0xcc
.Lb185: movl $0x2b9, %eax
    ret
    .p2align 4, 0xcc
.Lb186: movl $0x2ba, %eax
    ret
    .p2align 4, 0xcc
.Lb187: movl $0x2bb, %eax
    ret
    .p2align 4, 0xcc
.Lb188: movl $0x2bc, %eax
    ret
    .p2align 4, 0xcc
.Lb189: movl $0x2bd, %eax
    ret
    .p2align 4, 0xcc
.Lb190: movl $0x2be, %eax
    ret
    .p2align 4, 0xcc
.Lb191: movl $0x2bf, %eax
    ret
    .p2align 4, 0xcc
.Lb192: movl $0x2c0, %eax
    ret
    .p2align 4, 0xcc
.Lb193: movl $0x2c1, %eax
    ret
    .p2align 4, 0xcc
.Lb194: movl $0x2c2, %eax
    ret
    .p2align 4, 0xcc
.Lb195: movl $0x2c3, %eax
    ret
    .p2align 4, 0xcc
.Lb196: movl $0x2c4, %eax
    ret
    .p2align 4, 0xcc
.Lb197: movl $0x2c5, %eax
    ret
    .p2align 4, 0xcc
.Lb198: movl $0x2c6, %eax
    ret
    .p2align 4, 0xcc
.Lb199: movl $0x2c7, %eax
    ret
    .p2align 4, 0xcc
.Lb200: movl $0x2c8, %eax
    ret
    .p2align 4, 0xcc
.Lb201: movl $0x2c9, %eax
    ret
    .p2align 4, 0xcc
.Lb202: movl $0x2ca, %eax
    ret
    .p2align 4, 0xcc
.Lb203: movl $0x2cb, %eax
    ret
    .p2align 4, 0xcc
.Lb204: movl $0x2cc, %eax
    ret
    .p2align 4, 0xcc
.Lb205: movl $0x2cd, %eax
    ret
    .p2align 4, 0xcc
.Lb206: movl $0x2ce, %eax
    ret
    .p2align 4, 0xcc
.Lb207: movl $0x2cf, %eax
    ret
    .p2align 4, 0xcc
.Lb208: movl $0x2d0, %eax
    ret
    .p2align 4, 0xcc
.Lb209: movl $0x2d1, %eax
    ret
    .p2align 4, 0xcc
.Lb210: movl $0x2d2, %eax
    ret
    .p2align 4, 0xcc
.Lb211: movl $0x2d3, %eax
    ret
    .p2align 4, 0xcc
.Lb212: movl $0x2d4, %eax
    ret
    .p2align 4, 0xcc
.Lb213: movl $0x2d5, %eax
    ret
    .p2align 4, 0xcc
.Lb214: movl $0x2d6, %eax
    ret
    .p2align 4, 0xcc
.Lb215: movl $0x2d7, %eax
    ret
    .p2align 4, 0xcc
.Lb216: movl $0x2d8, %eax
    ret
    .p2align 4, 0xcc
.Lb217: movl $0x2d9, %eax
    ret
    .p2align 4, 0xcc
.Lb218: movl $0x2da, %eax
    ret
    .p2align 4, 0xcc
.Lb219: movl $0x2db, %eax
    ret
    .p2align 4, 0xcc
.Lb220: movl $0x2dc, %eax
    ret
    .p2align 4, 0xcc
.Lb221: movl $0x2dd, %eax
    ret
    .p2align 4, 0xcc
.Lb222: movl $0x2de, %eax
    ret
    .p2align 4, 0xcc
.Lb223: movl $0x2df, %eax
    ret
    .p2align 4, 0xcc
.Lb224: movl $0x2e0, %eax
    ret
    .p2align 4, 0xcc
.Lb225: movl $0x2e1, %eax
    ret
    .p2align 4, 0xcc
.Lb226: movl $0x2e2, %eax
    ret
    .p2align 4, 0xcc
.Lb227: movl $0x2e3, %eax
    ret
    .p2align 4, 0xcc
.Lb228: movl $0x2e4, %eax
    ret
    .p2align 4, 0xcc
.Lb229: movl $0x2e5, %eax
    ret
    .p2align 4, 0xcc
.Lb230: movl $0x2e6, %eax
    ret
    .p2align 4, 0xcc
.Lb231: movl $0x2e7, %eax
    ret
    .p2align 4, 0xcc
.Lb232: movl $0x2e8, %eax
    ret
    .p2align 4, 0xcc
.Lb233: movl $0x2e9, %eax
    ret
    .p2align 4, 0xcc
.Lb234: movl $0x2ea, %eax
    ret
    .p2align 4, 0xcc
.Lb235: movl $0x2eb, %eax
    ret
    .p2align 4, 0xcc
.Lb236: movl $0x2ec, %eax
    ret
    .p2align 4, 0xcc
.Lb237: movl $0x2ed, %eax
    ret
    .p2align 4, 0xcc
.Lb238: movl $0x2ee, %eax
    ret
    .p2align 4, 0xcc
.Lb239: movl $0x2ef, %eax
    ret
    .p2align 4, 0xcc
.Lb240: movl $0x2f0, %eax
    ret
    .p2align 4, 0xcc
.Lb241: movl $0x2f1, %eax
    ret
    .p2align 4, 0xcc
.Lb242: movl $0x2f2, %eax
    ret
    .p2align 4, 0xcc
.Lb243: movl $0x2f3, %eax
    ret
    .p2align 4, 0xcc
.Lb244: movl $0x2f4, %eax
    ret
    .p2align 4, 0xcc
.Lb245: movl $0x2f5, %eax
    ret
    .p2align 4, 0xcc
.Lb246: movl $0x2f6, %eax
    ret
    .p2align 4, 0xcc
.Lb247: movl $0x2f7, %eax
    ret
    .p2align 4, 0xcc
.Lb248: movl $0x2f8, %eax
    ret
    .p2align 4, 0xcc
.Lb249: movl $0x2f9, %eax
    ret
    .p2align 4, 0xcc
.Lb250: movl $0x2fa, %eax
    ret
    .p2align 4, 0xcc
.Lb251: movl $0x2fb, %eax
    ret
    .p2align 4, 0xcc
.Lb252: movl $0x2fc, %eax
    ret
    .p2align 4, 0xcc
.Lb253: movl $0x2fd, %eax
    ret
    .p2align 4, 0xcc
.Lb254: movl $0x2fe, %eax
    ret
    .p2align 4, 0xcc
.Lb255: movl $0x2ff, %eax
    ret
    .size byte_index, .-byte_index

    .section .rodata
    .p2align 2
.Ltab_c:
    .long .Lc0-.Ltab_c
    .long .Lc1-.Ltab_c
    .long .Lc2-.Ltab_c
    .long .Lc3-.Ltab_c
    .long .Lc4-.Ltab_c
    .long .Lc5-.Ltab_c
    .long .Lc6-.Ltab_c
    .long .Lc7-.Ltab_c
    .long .Lc8-.Ltab_c
    .long .Lc9-.Ltab_c
    .long .Lc10-.Ltab_c
    .long .Lc11-.Ltab_c
    .long .Lc12-.Ltab_c
    .long .Lc13-.Ltab_c
    .long .Lc14-.Ltab_c
    .long .Lc15-.Ltab_c
    .long .Lc16-.Ltab_c
    .long .Lc17-.Ltab_c
    .long .Lc18-.Ltab_c
    .long .Lc19-.Ltab_c
    .long .Lc20-.Ltab_c
    .long .Lc21-.Ltab_c
    .long .Lc22-.Ltab_c
    .long .Lc23-.Ltab_c
    .long .Lc24-.Ltab_c
    .long .Lc25-.Ltab_c
    .long .Lc26-.Ltab_c
    .long .Lc27-.Ltab_c
    .long .Lc28-.Ltab_c
    .long .Lc29-.Ltab_c
    .long .Lc30-.Ltab_c
    .long .Lc31-.Ltab_c
    .long .Lc32-.Ltab_c
    .long .Lc33-.Ltab_c
    .long .Lc34-.Ltab_c
    .long .Lc35-.Ltab_c
    .long .Lc36-.Ltab_c
    .long .Lc37-.Ltab_c
    .long .Lc38-.Ltab_c
    .long .Lc39-.Ltab_c
    .long .Lc40-.Ltab_c
    .long .Lc41-.Ltab_c
    .long .Lc42-.Ltab_c
    .long .Lc43-.Ltab_c
    .long .Lc44-.Ltab_c
    .long .Lc45-.Ltab_c
    .long .Lc46-.Ltab_c
    .long .Lc47-.Ltab_c
    .long .Lc48-.Ltab_c
    .long .Lc49-.Ltab_c
    .long .Lc50-.Ltab_c
    .long .Lc51-.Ltab_c
    .long .Lc52-.Ltab_c
    .long .Lc53-.Ltab_c
    .long .Lc54-.Ltab_c
    .long .Lc55-.Ltab_c
    .long .Lc56-.Ltab_c
    .long .Lc57-.Ltab_c
    .long .Lc58-.Ltab_c
    .long .Lc59-.Ltab_c
    .long .Lc60-.Ltab_c
    .long .Lc61-.Ltab_c
    .long .Lc62-.Ltab_c
    .long .Lc63-.Ltab_c
    .long .Lc64-.Ltab_c
    .long .Lc65-.Ltab_c
    .long .Lc66-.Ltab_c
    .long .Lc67-.Ltab_c
    .long .Lc68-.Ltab_c
    .long .Lc69-.Ltab_c
    .long .Lc70-.Ltab_c
    .long .Lc71-.Ltab_c
    .long .Lc72-.Ltab_c
    .long .Lc73-.Ltab_c
    .long .Lc74-.Ltab_c
    .long .Lc75-.Ltab_c
    .long .Lc76-.Ltab_c
    .long .Lc77-.Ltab_c
    .long .Lc78-.Ltab_c
    .long .Lc79-.Ltab_c
    .long .Lc80-.Ltab_c
    .long .Lc81-.Ltab_c
    .long .Lc82-.Ltab_c
    .long .Lc83-.Ltab_c
    .long .Lc84-.Ltab_c
    .long .Lc85-.Ltab_c
    .long .Lc86-.Ltab_c
    .long .Lc87-.Ltab_c
    .long .Lc88-.Ltab_c
    .long .Lc89-.Ltab_c
    .long .Lc90-.Ltab_c
    .long .Lc91-.Ltab_c
    .long .Lc92-.Ltab_c
    .long .Lc93-.Ltab_c
    .long .Lc94-.Ltab_c
    .long .Lc95-.Ltab_c
    .long .Lc96-.Ltab_c
    .long .Lc97-.Ltab_c
    .long .Lc98-.Ltab_c
    .long .Lc99-.Ltab_c
    .long .Lc100-.Ltab_c
    .long .Lc101-.Ltab_c
    .long .Lc102-.Ltab_c
    .long .Lc103-.Ltab_c
    .long .Lc104-.Ltab_c
    .long .Lc105-.Ltab_c
    .long .Lc106-.Ltab_c
    .long .Lc107-.Ltab_c
    .long .Lc108-.Ltab_c
    .long .Lc109-.Ltab_c
    .long .Lc110-.Ltab_c
    .long .Lc111-.Ltab_c
    .long .Lc112-.Ltab_c
    .long .Lc113-.Ltab_c
    .long .Lc114-.Ltab_c
    .long .Lc115-.Ltab_c
    .long .Lc116-.Ltab_c
    .long .Lc117-.Ltab_c
    .long .Lc118-.Ltab_c
    .long .Lc119-.Ltab_c
    .long .Lc120-.Ltab_c
    .long .Lc121-.Ltab_c
    .long .Lc122-.Ltab_c
    .long .Lc123-.Ltab_c
    .long .Lc124-.Ltab_c
    .long .Lc125-.Ltab_c
    .long .Lc126-.Ltab_c
    .long .Lc127-.Ltab_c
    .long .Lc128-.Ltab_c
    .long .Lc129-.Ltab_c
    .long .Lc130-.Ltab_c
    .long .Lc131-.Ltab_c
    .long .Lc132-.Ltab_c
    .long .Lc133-.Ltab_c
    .long .Lc134-.Ltab_c
    .long .Lc135-.Ltab_c
    .long .Lc136-.Ltab_c
    .long .Lc137-.Ltab_c
    .long .Lc138-.Ltab_c
    .long .Lc139-.Ltab_c
    .long .Lc140-.Ltab_c
    .long .Lc141-.Ltab_c
    .long .Lc142-.Ltab_c
    .long .Lc143-.Ltab_c
    .long .Lc144-.Ltab_c
    .long .Lc145-.Ltab_c
    .long .Lc146-.Ltab_c
    .long .Lc147-.Ltab_c
    .long .Lc148-.Ltab_c
    .long .Lc149-.Ltab_c
    .long .Lc150-.Ltab_c
    .long .Lc151-.Ltab_c
    .long .Lc152-.Ltab_c
    .long .Lc153-.Ltab_c
    .long .Lc154-.Ltab_c
    .long .Lc155-.Ltab_c
    .long .Lc156-.Ltab_c
    .long .Lc157-.Ltab_c
    .long .Lc158-.Ltab_c
    .long .Lc159-.Ltab_c
    .long .Lc160-.Ltab_c
    .long .Lc161-.Ltab_c
    .long .Lc162-.Ltab_c
    .long .Lc163-.Ltab_c
    .long .Lc164-.Ltab_c
    .long .Lc165-.Ltab_c
    .long .Lc166-.Ltab_c
    .long .Lc167-.Ltab_c
    .long .Lc168-.Ltab_c
    .long .Lc169-.Ltab_c
    .long .Lc170-.Ltab_c
    .long .Lc171-.Ltab_c
    .long .Lc172-.Ltab_c
    .long .Lc173-.Ltab_c
    .long .Lc174-.Ltab_c
    .long .Lc175-.Ltab_c
    .long .Lc176-.Ltab_c
    .long .Lc177-.Ltab_c
    .long .Lc178-.Ltab_c
    .long .Lc179-.Ltab_c
    .long .Lc180-.Ltab_c
    .long .Lc181-.Ltab_c
    .long .Lc182-.Ltab_c
    .long .Lc183-.Ltab_c
    .long .Lc184-.Ltab_c
    .long .Lc185-.Ltab_c
    .long .Lc186-.Ltab_c
    .long .Lc187-.Ltab_c
    .long .Lc188-.Ltab_c
    .long .Lc189-.Ltab_c
    .long .Lc190-.Ltab_c
    .long .Lc191-.Ltab_c
    .long .Lc192-.Ltab_c
    .long .Lc193-.Ltab_c
    .long .Lc194-.Ltab_c
    .long .Lc195-.Ltab_c
    .long .Lc196-.Ltab_c
    .long .Lc197-.Ltab_c
    .long .Lc198-.Ltab_c
    .long .Lc199-.Ltab_c
    .long .Lc200-.Ltab_c
    .long .Lc201-.Ltab_c
    .long .Lc202-.Ltab_c
    .long .Lc203-.Ltab_c
    .long .Lc204-.Ltab_c
    .long .Lc205-.Ltab_c
    .long .Lc206-.Ltab_c
    .long .Lc207-.Ltab_c
    .long .Lc208-.Ltab_c
    .long .Lc209-.Ltab_c
    .long .Lc210-.Ltab_c
    .long .Lc211-.Ltab_c
    .long .Lc212-.Ltab_c
    .long .Lc213-.Ltab_c
    .long .Lc214-.Ltab_c
    .long .Lc215-.Ltab_c
    .long .Lc216-.Ltab_c
    .long .Lc217-.Ltab_c
    .long .Lc218-.Ltab_c
    .long .Lc219-.Ltab_c
    .long .Lc220-.Ltab_c
    .long .Lc221-.Ltab_c
    .long .Lc222-.Ltab_c
    .long .Lc223-.Ltab_c
    .long .Lc224-.Ltab_c
    .long .Lc225-.Ltab_c
    .long .Lc226-.Ltab_c
    .long .Lc227-.Ltab_c
    .long .Lc228-.Ltab_c
    .long .Lc229-.Ltab_c
    .long .Lc230-.Ltab_c
    .long .Lc231-.Ltab_c
    .long .Lc232-.Ltab_c
    .long .Lc233-.Ltab_c
    .long .Lc234-.Ltab_c
    .long .Lc235-.Ltab_c
    .long .Lc236-.Ltab_c
    .long .Lc237-.Ltab_c
    .long .Lc238-.Ltab_c
    .long .Lc239-.Ltab_c
    .long .Lc240-.Ltab_c
    .long .Lc241-.Ltab_c
    .long .Lc242-.Ltab_c
    .long .Lc243-.Ltab_c
    .long .Lc244-.Ltab_c
    .long .Lc245-.Ltab_c
    .long .Lc246-.Ltab_c
    .long .Lc247-.Ltab_c
    .long .Lc248-.Ltab_c
    .long .Lc249-.Ltab_c
    .long .Lc250-.Ltab_c
    .long .Lc251-.Ltab_c
    .long .Lc252-.Ltab_c
    .long .Lc253-.Ltab_c
    .long .Lc254-.Ltab_c
    .long .Lc255-.Ltab_c
.Ltab_a:
    .long .La0-.Ltab_a
    .long .La1-.Ltab_a
    .long .La2-.Ltab_a
    .long .La3-.Ltab_a
.Ltab_b:
    .long .Lb0-.Ltab_b
    .long .Lb1-.Ltab_b
    .long .Lb2-.Ltab_b
    .long .Lb3-.Ltab_b
    .long .Lb4-.Ltab_b
    .long .Lb5-.Ltab_b
    .long .Lb6-.Ltab_b
    .long .Lb7-.Ltab_b
    .long .Lb8-.Ltab_b
    .long .Lb9-.Ltab_b
    .long .Lb10-.Ltab_b
    .long .Lb11-.Ltab_b
    .long .Lb12-.Ltab_b
    .long .Lb13-.Ltab_b
    .long .Lb14-.Ltab_b
    .long .Lb15-.Ltab_b
    .long .Lb16-.Ltab_b
    .long .Lb17-.Ltab_b
    .long .Lb18-.Ltab_b
    .long .Lb19-.Ltab_b
    .long .Lb20-.Ltab_b
    .long .Lb21-.Ltab_b
    .long .Lb22-.Ltab_b
    .long .Lb23-.Ltab_b
    .long .Lb24-.Ltab_b
    .long .Lb25-.Ltab_b
    .long .Lb26-.Ltab_b
    .long .Lb27-.Ltab_b
    .long .Lb28-.Ltab_b
    .long .Lb29-.Ltab_b
    .long .Lb30-.Ltab_b
    .long .Lb31-.Ltab_b
    .long .Lb32-.Ltab_b
    .long .Lb33-.Ltab_b
    .long .Lb34-.Ltab_b
    .long .Lb35-.Ltab_b
    .long .Lb36-.Ltab_b
    .long .Lb37-.Ltab_b
    .long .Lb38-.Ltab_b
    .long .Lb39-.Ltab_b
    .long .Lb40-.Ltab_b
    .long .Lb41-.Ltab_b
    .long .Lb42-.Ltab_b
    .long .Lb43-.Ltab_b
    .long .Lb44-.Ltab_b
    .long .Lb45-.Ltab_b
    .long .Lb46-.Ltab_b
    .long .Lb47-.Ltab_b
    .long .Lb48-.Ltab_b
    .long .Lb49-.Ltab_b
    .long .Lb50-.Ltab_b
    .long .Lb51-.Ltab_b
    .long .Lb52-.Ltab_b
    .long .Lb53-.Ltab_b
    .long .Lb54-.Ltab_b
    .long .Lb55-.Ltab_b
    .long .Lb56-.Ltab_b
    .long .Lb57-.Ltab_b
    .long .Lb58-.Ltab_b
    .long .Lb59-.Ltab_b
    .long .Lb60-.Ltab_b
    .long .Lb61-.Ltab_b
    .long .Lb62-.Ltab_b
    .long .Lb63-.Ltab_b
    .long .Lb64-.Ltab_b
    .long .Lb65-.Ltab_b
    .long .Lb66-.Ltab_b
    .long .Lb67-.Ltab_b
    .long .Lb68-.Ltab_b
    .long .Lb69-.Ltab_b
    .long .Lb70-.Ltab_b
    .long .Lb71-.Ltab_b
    .long .Lb72-.Ltab_b
    .long .Lb73-.Ltab_b
    .long .Lb74-.Ltab_b
    .long .Lb75-.Ltab_b
    .long .Lb76-.Ltab_b
    .long .Lb77-.Ltab_b
    .long .Lb78-.Ltab_b
    .long .Lb79-.Ltab_b
    .long .Lb80-.Ltab_b
    .long .Lb81-.Ltab_b
    .long .Lb82-.Ltab_b
    .long .Lb83-.Ltab_b
    .long .Lb84-.Ltab_b
    .long .Lb85-.Ltab_b
    .long .Lb86-.Ltab_b
    .long .Lb87-.Ltab_b
    .long .Lb88-.Ltab_b
    .long .Lb89-.Ltab_b
    .long .Lb90-.Ltab_b
    .long .Lb91-.Ltab_b
    .long .Lb92-.Ltab_b
    .long .Lb93-.Ltab_b
    .long .Lb94-.Ltab_b
    .long .Lb95-.Ltab_b
    .long .Lb96-.Ltab_b
    .long .Lb97-.Ltab_b
    .long .Lb98-.Ltab_b
    .long .Lb99-.Ltab_b
    .long .Lb100-.Ltab_b
    .long .Lb101-.Ltab_b
    .long .Lb102-.Ltab_b
    .long .Lb103-.Ltab_b
    .long .Lb104-.Ltab_b
    .long .Lb105-.Ltab_b
    .long .Lb106-.Ltab_b
    .long .Lb107-.Ltab_b
    .long .Lb108-.Ltab_b
    .long .Lb109-.Ltab_b
    .long .Lb110-.Ltab_b
    .long .Lb111-.Ltab_b
    .long .Lb112-.Ltab_b
    .long .Lb113-.Ltab_b
    .long .Lb114-.Ltab_b
    .long .Lb115-.Ltab_b
    .long .Lb116-.Ltab_b
    .long .Lb117-.Ltab_b
    .long .Lb118-.Ltab_b
    .long .Lb119-.Ltab_b
    .long .Lb120-.Ltab_b
    .long .Lb121-.Ltab_b
    .long .Lb122-.Ltab_b
    .long .Lb123-.Ltab_b
    .long .Lb124-.Ltab_b
    .long .Lb125-.Ltab_b
    .long .Lb126-.Ltab_b
    .long .Lb127-.Ltab_b
    .long .Lb128-.Ltab_b
    .long .Lb129-.Ltab_b
    .long .Lb130-.Ltab_b
    .long .Lb131-.Ltab_b
    .long .Lb132-.Ltab_b
    .long .Lb133-.Ltab_b
    .long .Lb134-.Ltab_b
    .long .Lb135-.Ltab_b
    .long .Lb136-.Ltab_b
    .long .Lb137-.Ltab_b
    .long .Lb138-.Ltab_b
    .long .Lb139-.Ltab_b
    .long .Lb140-.Ltab_b
    .long .Lb141-.Ltab_b
    .long .Lb142-.Ltab_b
    .long .Lb143-.Ltab_b
    .long .Lb144-.Ltab_b
    .long .Lb145-.Ltab_b
    .long .Lb146-.Ltab_b
    .long .Lb147-.Ltab_b
    .long .Lb148-.Ltab_b
    .long .Lb149-.Ltab_b
    .long .Lb150-.Ltab_b
    .long .Lb151-.Ltab_b
    .long .Lb152-.Ltab_b
    .long .Lb153-.Ltab_b
    .long .Lb154-.Ltab_b
    .long .Lb155-.Ltab_b
    .long .Lb156-.Ltab_b
    .long .Lb157-.Ltab_b
    .long .Lb158-.Ltab_b
    .long .Lb159-.Ltab_b
    .long .Lb160-.Ltab_b
    .long .Lb161-.Ltab_b
    .long .Lb162-.Ltab_b
    .long .Lb163-.Ltab_b
    .long .Lb164-.Ltab_b
    .long .Lb165-.Ltab_b
    .long .Lb166-.Ltab_b
    .long .Lb167-.Ltab_b
    .long .Lb168-.Ltab_b
    .long .Lb169-.Ltab_b
    .long .Lb170-.Ltab_b
    .long .Lb171-.Ltab_b
    .long .Lb172-.Ltab_b
    .long .Lb173-.Ltab_b
    .long .Lb174-.Ltab_b
    .long .Lb175-.Ltab_b
    .long .Lb176-.Ltab_b
    .long .Lb177-.Ltab_b
    .long .Lb178-.Ltab_b
    .long .Lb179-.Ltab_b
    .long .Lb180-.Ltab_b
    .long .Lb181-.Ltab_b
    .long .Lb182-.Ltab_b
    .long .Lb183-.Ltab_b
    .long .Lb184-.Ltab_b
    .long .Lb185-.Ltab_b
    .long .Lb186-.Ltab_b
    .long .Lb187-.Ltab_b
    .long .Lb188-.Ltab_b
    .long .Lb189-.Ltab_b
    .long .Lb190-.Ltab_b
    .long .Lb191-.Ltab_b
    .long .Lb192-.Ltab_b
    .long .Lb193-.Ltab_b
    .long .Lb194-.Ltab_b
    .long .Lb195-.Ltab_b
    .long .Lb196-.Ltab_b
    .long .Lb197-.Ltab_b
    .long .Lb198-.Ltab_b
    .long .Lb199-.Ltab_b
    .long .Lb200-.Ltab_b
    .long .Lb201-.Ltab_b
    .long .Lb202-.Ltab_b
    .long .Lb203-.Ltab_b
    .long .Lb204-.Ltab_b
    .long .Lb205-.Ltab_b
    .long .Lb206-.Ltab_b
    .long .Lb207-.Ltab_b
    .long .Lb208-.Ltab_b
    .long .Lb209-.Ltab_b
    .long .Lb210-.Ltab_b
    .long .Lb211-.Ltab_b
    .long .Lb212-.Ltab_b
    .long .Lb213-.Ltab_b
    .long .Lb214-.Ltab_b
    .long .Lb215-.Ltab_b
    .long .Lb216-.Ltab_b
    .long .Lb217-.Ltab_b
    .long .Lb218-.Ltab_b
    .long .Lb219-.Ltab_b
    .long .Lb220-.Ltab_b
    .long .Lb221-.Ltab_b
    .long .Lb222-.Ltab_b
    .long .Lb223-.Ltab_b
    .long .Lb224-.Ltab_b
    .long .Lb225-.Ltab_b
    .long .Lb226-.Ltab_b
    .long .Lb227-.Ltab_b
    .long .Lb228-.Ltab_b
    .long .Lb229-.Ltab_b
    .long .Lb230-.Ltab_b
    .long .Lb231-.Ltab_b
    .long .Lb232-.Ltab_b
    .long .Lb233-.Ltab_b
    .long .Lb234-.Ltab_b
    .long .Lb235-.Ltab_b
    .long .Lb236-.Ltab_b
    .long .Lb237-.Ltab_b
    .long .Lb238-.Ltab_b
    .long .Lb239-.Ltab_b
    .long .Lb240-.Ltab_b
    .long .Lb241-.Ltab_b
    .long .Lb242-.Ltab_b
    .long .Lb243-.Ltab_b
    .long .Lb244-.Ltab_b
    .long .Lb245-.Ltab_b
    .long .Lb246-.Ltab_b
    .long .Lb247-.Ltab_b
    .long .Lb248-.Ltab_b
    .long .Lb249-.Ltab_b
    .long .Lb250-.Ltab_b
    .long .Lb251-.Ltab_b
    .long .Lb252-.Ltab_b
    .long .Lb253-.Ltab_b
    .long .Lb254-.Ltab_b
    .long .Lb255-.Ltab_b
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
