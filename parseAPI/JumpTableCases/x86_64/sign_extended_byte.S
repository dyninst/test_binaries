/* #2766: a byte sign-extended to 64 bits, then biased by 0x80: movsbq (%rdi),%rax;
 * addq $0x80,%rax. The byte is -128..127, so the index is 0..255; read as an
 * unsigned byte, it would be 0x80..0x17f.
 *
 * sign_extended_byte(p): 272-entry table of 32-bit offsets, no range check.
 *
 * Expected CFG: exactly 256 targets, .Lh0 .. .Lh255. The other entries lead to
 * .Lx256 .. .Lx271, code inside the function, so a read past the index range
 * shows as extra targets.
 */
    .text
    .globl sign_extended_byte
    .type sign_extended_byte, @function
    .p2align 4, 0xcc
sign_extended_byte:
    movsbq (%rdi), %rax
    addq $0x80, %rax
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
.Lh102: movl $0x66, %eax
    ret
.Lh103: movl $0x67, %eax
    ret
.Lh104: movl $0x68, %eax
    ret
.Lh105: movl $0x69, %eax
    ret
.Lh106: movl $0x6a, %eax
    ret
.Lh107: movl $0x6b, %eax
    ret
.Lh108: movl $0x6c, %eax
    ret
.Lh109: movl $0x6d, %eax
    ret
.Lh110: movl $0x6e, %eax
    ret
.Lh111: movl $0x6f, %eax
    ret
.Lh112: movl $0x70, %eax
    ret
.Lh113: movl $0x71, %eax
    ret
.Lh114: movl $0x72, %eax
    ret
.Lh115: movl $0x73, %eax
    ret
.Lh116: movl $0x74, %eax
    ret
.Lh117: movl $0x75, %eax
    ret
.Lh118: movl $0x76, %eax
    ret
.Lh119: movl $0x77, %eax
    ret
.Lh120: movl $0x78, %eax
    ret
.Lh121: movl $0x79, %eax
    ret
.Lh122: movl $0x7a, %eax
    ret
.Lh123: movl $0x7b, %eax
    ret
.Lh124: movl $0x7c, %eax
    ret
.Lh125: movl $0x7d, %eax
    ret
.Lh126: movl $0x7e, %eax
    ret
.Lh127: movl $0x7f, %eax
    ret
.Lh128: movl $0x80, %eax
    ret
.Lh129: movl $0x81, %eax
    ret
.Lh130: movl $0x82, %eax
    ret
.Lh131: movl $0x83, %eax
    ret
.Lh132: movl $0x84, %eax
    ret
.Lh133: movl $0x85, %eax
    ret
.Lh134: movl $0x86, %eax
    ret
.Lh135: movl $0x87, %eax
    ret
.Lh136: movl $0x88, %eax
    ret
.Lh137: movl $0x89, %eax
    ret
.Lh138: movl $0x8a, %eax
    ret
.Lh139: movl $0x8b, %eax
    ret
.Lh140: movl $0x8c, %eax
    ret
.Lh141: movl $0x8d, %eax
    ret
.Lh142: movl $0x8e, %eax
    ret
.Lh143: movl $0x8f, %eax
    ret
.Lh144: movl $0x90, %eax
    ret
.Lh145: movl $0x91, %eax
    ret
.Lh146: movl $0x92, %eax
    ret
.Lh147: movl $0x93, %eax
    ret
.Lh148: movl $0x94, %eax
    ret
.Lh149: movl $0x95, %eax
    ret
.Lh150: movl $0x96, %eax
    ret
.Lh151: movl $0x97, %eax
    ret
.Lh152: movl $0x98, %eax
    ret
.Lh153: movl $0x99, %eax
    ret
.Lh154: movl $0x9a, %eax
    ret
.Lh155: movl $0x9b, %eax
    ret
.Lh156: movl $0x9c, %eax
    ret
.Lh157: movl $0x9d, %eax
    ret
.Lh158: movl $0x9e, %eax
    ret
.Lh159: movl $0x9f, %eax
    ret
.Lh160: movl $0xa0, %eax
    ret
.Lh161: movl $0xa1, %eax
    ret
.Lh162: movl $0xa2, %eax
    ret
.Lh163: movl $0xa3, %eax
    ret
.Lh164: movl $0xa4, %eax
    ret
.Lh165: movl $0xa5, %eax
    ret
.Lh166: movl $0xa6, %eax
    ret
.Lh167: movl $0xa7, %eax
    ret
.Lh168: movl $0xa8, %eax
    ret
.Lh169: movl $0xa9, %eax
    ret
.Lh170: movl $0xaa, %eax
    ret
.Lh171: movl $0xab, %eax
    ret
.Lh172: movl $0xac, %eax
    ret
.Lh173: movl $0xad, %eax
    ret
.Lh174: movl $0xae, %eax
    ret
.Lh175: movl $0xaf, %eax
    ret
.Lh176: movl $0xb0, %eax
    ret
.Lh177: movl $0xb1, %eax
    ret
.Lh178: movl $0xb2, %eax
    ret
.Lh179: movl $0xb3, %eax
    ret
.Lh180: movl $0xb4, %eax
    ret
.Lh181: movl $0xb5, %eax
    ret
.Lh182: movl $0xb6, %eax
    ret
.Lh183: movl $0xb7, %eax
    ret
.Lh184: movl $0xb8, %eax
    ret
.Lh185: movl $0xb9, %eax
    ret
.Lh186: movl $0xba, %eax
    ret
.Lh187: movl $0xbb, %eax
    ret
.Lh188: movl $0xbc, %eax
    ret
.Lh189: movl $0xbd, %eax
    ret
.Lh190: movl $0xbe, %eax
    ret
.Lh191: movl $0xbf, %eax
    ret
.Lh192: movl $0xc0, %eax
    ret
.Lh193: movl $0xc1, %eax
    ret
.Lh194: movl $0xc2, %eax
    ret
.Lh195: movl $0xc3, %eax
    ret
.Lh196: movl $0xc4, %eax
    ret
.Lh197: movl $0xc5, %eax
    ret
.Lh198: movl $0xc6, %eax
    ret
.Lh199: movl $0xc7, %eax
    ret
.Lh200: movl $0xc8, %eax
    ret
.Lh201: movl $0xc9, %eax
    ret
.Lh202: movl $0xca, %eax
    ret
.Lh203: movl $0xcb, %eax
    ret
.Lh204: movl $0xcc, %eax
    ret
.Lh205: movl $0xcd, %eax
    ret
.Lh206: movl $0xce, %eax
    ret
.Lh207: movl $0xcf, %eax
    ret
.Lh208: movl $0xd0, %eax
    ret
.Lh209: movl $0xd1, %eax
    ret
.Lh210: movl $0xd2, %eax
    ret
.Lh211: movl $0xd3, %eax
    ret
.Lh212: movl $0xd4, %eax
    ret
.Lh213: movl $0xd5, %eax
    ret
.Lh214: movl $0xd6, %eax
    ret
.Lh215: movl $0xd7, %eax
    ret
.Lh216: movl $0xd8, %eax
    ret
.Lh217: movl $0xd9, %eax
    ret
.Lh218: movl $0xda, %eax
    ret
.Lh219: movl $0xdb, %eax
    ret
.Lh220: movl $0xdc, %eax
    ret
.Lh221: movl $0xdd, %eax
    ret
.Lh222: movl $0xde, %eax
    ret
.Lh223: movl $0xdf, %eax
    ret
.Lh224: movl $0xe0, %eax
    ret
.Lh225: movl $0xe1, %eax
    ret
.Lh226: movl $0xe2, %eax
    ret
.Lh227: movl $0xe3, %eax
    ret
.Lh228: movl $0xe4, %eax
    ret
.Lh229: movl $0xe5, %eax
    ret
.Lh230: movl $0xe6, %eax
    ret
.Lh231: movl $0xe7, %eax
    ret
.Lh232: movl $0xe8, %eax
    ret
.Lh233: movl $0xe9, %eax
    ret
.Lh234: movl $0xea, %eax
    ret
.Lh235: movl $0xeb, %eax
    ret
.Lh236: movl $0xec, %eax
    ret
.Lh237: movl $0xed, %eax
    ret
.Lh238: movl $0xee, %eax
    ret
.Lh239: movl $0xef, %eax
    ret
.Lh240: movl $0xf0, %eax
    ret
.Lh241: movl $0xf1, %eax
    ret
.Lh242: movl $0xf2, %eax
    ret
.Lh243: movl $0xf3, %eax
    ret
.Lh244: movl $0xf4, %eax
    ret
.Lh245: movl $0xf5, %eax
    ret
.Lh246: movl $0xf6, %eax
    ret
.Lh247: movl $0xf7, %eax
    ret
.Lh248: movl $0xf8, %eax
    ret
.Lh249: movl $0xf9, %eax
    ret
.Lh250: movl $0xfa, %eax
    ret
.Lh251: movl $0xfb, %eax
    ret
.Lh252: movl $0xfc, %eax
    ret
.Lh253: movl $0xfd, %eax
    ret
.Lh254: movl $0xfe, %eax
    ret
.Lh255: movl $0xff, %eax
    ret
.Lx256: movl $0x1100, %eax
    ret
.Lx257: movl $0x1101, %eax
    ret
.Lx258: movl $0x1102, %eax
    ret
.Lx259: movl $0x1103, %eax
    ret
.Lx260: movl $0x1104, %eax
    ret
.Lx261: movl $0x1105, %eax
    ret
.Lx262: movl $0x1106, %eax
    ret
.Lx263: movl $0x1107, %eax
    ret
.Lx264: movl $0x1108, %eax
    ret
.Lx265: movl $0x1109, %eax
    ret
.Lx266: movl $0x110a, %eax
    ret
.Lx267: movl $0x110b, %eax
    ret
.Lx268: movl $0x110c, %eax
    ret
.Lx269: movl $0x110d, %eax
    ret
.Lx270: movl $0x110e, %eax
    ret
.Lx271: movl $0x110f, %eax
    ret
    .size sign_extended_byte, .-sign_extended_byte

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
    .long .Lh102-.Ltab
    .long .Lh103-.Ltab
    .long .Lh104-.Ltab
    .long .Lh105-.Ltab
    .long .Lh106-.Ltab
    .long .Lh107-.Ltab
    .long .Lh108-.Ltab
    .long .Lh109-.Ltab
    .long .Lh110-.Ltab
    .long .Lh111-.Ltab
    .long .Lh112-.Ltab
    .long .Lh113-.Ltab
    .long .Lh114-.Ltab
    .long .Lh115-.Ltab
    .long .Lh116-.Ltab
    .long .Lh117-.Ltab
    .long .Lh118-.Ltab
    .long .Lh119-.Ltab
    .long .Lh120-.Ltab
    .long .Lh121-.Ltab
    .long .Lh122-.Ltab
    .long .Lh123-.Ltab
    .long .Lh124-.Ltab
    .long .Lh125-.Ltab
    .long .Lh126-.Ltab
    .long .Lh127-.Ltab
    .long .Lh128-.Ltab
    .long .Lh129-.Ltab
    .long .Lh130-.Ltab
    .long .Lh131-.Ltab
    .long .Lh132-.Ltab
    .long .Lh133-.Ltab
    .long .Lh134-.Ltab
    .long .Lh135-.Ltab
    .long .Lh136-.Ltab
    .long .Lh137-.Ltab
    .long .Lh138-.Ltab
    .long .Lh139-.Ltab
    .long .Lh140-.Ltab
    .long .Lh141-.Ltab
    .long .Lh142-.Ltab
    .long .Lh143-.Ltab
    .long .Lh144-.Ltab
    .long .Lh145-.Ltab
    .long .Lh146-.Ltab
    .long .Lh147-.Ltab
    .long .Lh148-.Ltab
    .long .Lh149-.Ltab
    .long .Lh150-.Ltab
    .long .Lh151-.Ltab
    .long .Lh152-.Ltab
    .long .Lh153-.Ltab
    .long .Lh154-.Ltab
    .long .Lh155-.Ltab
    .long .Lh156-.Ltab
    .long .Lh157-.Ltab
    .long .Lh158-.Ltab
    .long .Lh159-.Ltab
    .long .Lh160-.Ltab
    .long .Lh161-.Ltab
    .long .Lh162-.Ltab
    .long .Lh163-.Ltab
    .long .Lh164-.Ltab
    .long .Lh165-.Ltab
    .long .Lh166-.Ltab
    .long .Lh167-.Ltab
    .long .Lh168-.Ltab
    .long .Lh169-.Ltab
    .long .Lh170-.Ltab
    .long .Lh171-.Ltab
    .long .Lh172-.Ltab
    .long .Lh173-.Ltab
    .long .Lh174-.Ltab
    .long .Lh175-.Ltab
    .long .Lh176-.Ltab
    .long .Lh177-.Ltab
    .long .Lh178-.Ltab
    .long .Lh179-.Ltab
    .long .Lh180-.Ltab
    .long .Lh181-.Ltab
    .long .Lh182-.Ltab
    .long .Lh183-.Ltab
    .long .Lh184-.Ltab
    .long .Lh185-.Ltab
    .long .Lh186-.Ltab
    .long .Lh187-.Ltab
    .long .Lh188-.Ltab
    .long .Lh189-.Ltab
    .long .Lh190-.Ltab
    .long .Lh191-.Ltab
    .long .Lh192-.Ltab
    .long .Lh193-.Ltab
    .long .Lh194-.Ltab
    .long .Lh195-.Ltab
    .long .Lh196-.Ltab
    .long .Lh197-.Ltab
    .long .Lh198-.Ltab
    .long .Lh199-.Ltab
    .long .Lh200-.Ltab
    .long .Lh201-.Ltab
    .long .Lh202-.Ltab
    .long .Lh203-.Ltab
    .long .Lh204-.Ltab
    .long .Lh205-.Ltab
    .long .Lh206-.Ltab
    .long .Lh207-.Ltab
    .long .Lh208-.Ltab
    .long .Lh209-.Ltab
    .long .Lh210-.Ltab
    .long .Lh211-.Ltab
    .long .Lh212-.Ltab
    .long .Lh213-.Ltab
    .long .Lh214-.Ltab
    .long .Lh215-.Ltab
    .long .Lh216-.Ltab
    .long .Lh217-.Ltab
    .long .Lh218-.Ltab
    .long .Lh219-.Ltab
    .long .Lh220-.Ltab
    .long .Lh221-.Ltab
    .long .Lh222-.Ltab
    .long .Lh223-.Ltab
    .long .Lh224-.Ltab
    .long .Lh225-.Ltab
    .long .Lh226-.Ltab
    .long .Lh227-.Ltab
    .long .Lh228-.Ltab
    .long .Lh229-.Ltab
    .long .Lh230-.Ltab
    .long .Lh231-.Ltab
    .long .Lh232-.Ltab
    .long .Lh233-.Ltab
    .long .Lh234-.Ltab
    .long .Lh235-.Ltab
    .long .Lh236-.Ltab
    .long .Lh237-.Ltab
    .long .Lh238-.Ltab
    .long .Lh239-.Ltab
    .long .Lh240-.Ltab
    .long .Lh241-.Ltab
    .long .Lh242-.Ltab
    .long .Lh243-.Ltab
    .long .Lh244-.Ltab
    .long .Lh245-.Ltab
    .long .Lh246-.Ltab
    .long .Lh247-.Ltab
    .long .Lh248-.Ltab
    .long .Lh249-.Ltab
    .long .Lh250-.Ltab
    .long .Lh251-.Ltab
    .long .Lh252-.Ltab
    .long .Lh253-.Ltab
    .long .Lh254-.Ltab
    .long .Lh255-.Ltab
    .long .Lx256-.Ltab                /* not an index of the jump */
    .long .Lx257-.Ltab                /* not an index of the jump */
    .long .Lx258-.Ltab                /* not an index of the jump */
    .long .Lx259-.Ltab                /* not an index of the jump */
    .long .Lx260-.Ltab                /* not an index of the jump */
    .long .Lx261-.Ltab                /* not an index of the jump */
    .long .Lx262-.Ltab                /* not an index of the jump */
    .long .Lx263-.Ltab                /* not an index of the jump */
    .long .Lx264-.Ltab                /* not an index of the jump */
    .long .Lx265-.Ltab                /* not an index of the jump */
    .long .Lx266-.Ltab                /* not an index of the jump */
    .long .Lx267-.Ltab                /* not an index of the jump */
    .long .Lx268-.Ltab                /* not an index of the jump */
    .long .Lx269-.Ltab                /* not an index of the jump */
    .long .Lx270-.Ltab                /* not an index of the jump */
    .long .Lx271-.Ltab                /* not an index of the jump */
    .long 0x7fff0000                /* not a code offset: ends any scan */

    .section .note.GNU-stack, "", @progbits
