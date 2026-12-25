/* #2689 (from the #2683 case): an over-read that the trim must remove slot by slot.
 * Each other_switch case is preceded by 128 nops: .LT3's entries, taken relative to .LT2
 * (120 bytes before .LT3), land on those nops, so a scan of .LT2 reads all 4 slots of .LT3
 * as code.  A trim that steps by the bound's stride (4*11 = 44) checks only .LT3's first slot.
 *
 * #2683 (and #2689): the index of a second jump table reaches it along three paths.
 *   1. k = kind (16-bit), range-checked (<= 29), through slot 0 of a FIRST table;
 *   2. k = 18 and 3. k = 7, set by slots 1 and 2 of that first table.
 * The bound slice for the second table ignores the first table's edges, so it sees
 * only {7, 18} and reads 2 of the 30 slots.  The real cases: index 0..29, each to
 * one of six case blocks; .Lcase_nested (indices 0 and 4) is reached by no other path.
 * A second function's table (.LT3) follows .LT2 directly, so any scan of .LT2 that
 * runs past index 29 over-reads into it (#2689: the trim must remove those edges).
 */
    .text
    .globl reloc_type
    .type reloc_type, @function
    .p2align 4, 0xcc
reloc_type:                       /* edi = spec, esi = kind */
    movzwl %si, %eax              /* k = kind */
    cmpl $29, %eax
    ja .Lother
    leal -100(%rdi), %edx         /* first switch: spec - 100 */
    cmpl $3, %edx
    ja .Lother
    leaq .LT1(%rip), %rcx
    movslq (%rcx,%rdx,4), %rdx
    addq %rcx, %rdx
    jmpq *%rdx                    /* first table */
.Lset18:
    movl $18, %eax
    jmp .Ljoin
.Lset7:
    movl $7, %eax
    jmp .Ljoin
.Ljoin:                           /* slot 0 of .LT1 lands here with k from the entry */
    movl %eax, %eax
    leaq .LT2(%rip), %rdx
    movslq (%rdx,%rax,4), %rax
    addq %rdx, %rax
    jmpq *%rax                    /* second table: no range check of its own */
.Lcase_nested:                    /* only indices 0 and 4 */
    movl $0x10, %eax
    ret
.Lcase_a:
    movl $0x20, %eax
    ret
.Lcase_b:
    movl $0x21, %eax
    ret
.Lcase_c:
    movl $0x22, %eax
    ret
.Lcase_d:
    movl $0x25, %eax              /* index 7 */
    ret
.Lcase_e:
    movl $0x29, %eax              /* index 18 */
    ret
.Lother:
    leal 0x3c0(%rax), %eax
    ret
    .size reloc_type, .-reloc_type

    .globl other_switch
    .type other_switch, @function
    .p2align 4, 0xcc
other_switch:                     /* owns .LT3, the table right after .LT2 */
    cmpl $3, %edi
    ja 1f
    movl %edi, %eax
    leaq .LT3(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
    .fill 128, 1, 0x90
.Lo0: movl $1, %eax
    ret
    .fill 128, 1, 0x90
.Lo1: movl $2, %eax
    ret
    .fill 128, 1, 0x90
.Lo2: movl $3, %eax
    ret
    .fill 128, 1, 0x90
.Lo3: movl $4, %eax
    ret
1:  xorl %eax, %eax
    ret
    .size other_switch, .-other_switch

    .section .rodata
    .p2align 2
.LT1:
    .long .Ljoin - .LT1, .Lset18 - .LT1, .Lset7 - .LT1, .Lother - .LT1
.LT2:                             /* 30 slots, index 0..29 */
    .long .Lcase_nested - .LT2, .Lcase_a - .LT2, .Lcase_b - .LT2, .Lcase_c - .LT2   /* 0-3 */
    .long .Lcase_nested - .LT2, .Lcase_a - .LT2, .Lcase_b - .LT2, .Lcase_d - .LT2   /* 4-7 */
    .long .Lcase_c - .LT2, .Lcase_a - .LT2, .Lcase_b - .LT2, .Lcase_c - .LT2        /* 8-11 */
    .long .Lcase_a - .LT2, .Lcase_b - .LT2, .Lcase_c - .LT2, .Lcase_a - .LT2        /* 12-15 */
    .long .Lcase_b - .LT2, .Lcase_c - .LT2, .Lcase_e - .LT2, .Lcase_a - .LT2        /* 16-19 */
    .long .Lcase_b - .LT2, .Lcase_c - .LT2, .Lcase_a - .LT2, .Lcase_b - .LT2        /* 20-23 */
    .long .Lcase_c - .LT2, .Lcase_a - .LT2, .Lcase_b - .LT2, .Lcase_c - .LT2        /* 24-27 */
    .long .Lcase_a - .LT2, .Lcase_b - .LT2                                          /* 28-29 */
.LT3:
    .long .Lo0 - .LT3, .Lo1 - .LT3, .Lo2 - .LT3, .Lo3 - .LT3
    .long 0x7fff0000              /* not a table entry: ends any scan */

    .section .note.GNU-stack, "", @progbits
