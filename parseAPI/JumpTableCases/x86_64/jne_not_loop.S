/* #2706: "!=" tests that are not loop exits.  The widening for a loop counter
 * with a "!= C" exit test must not read such a test as "less than C".
 *
 * jne_mid(sel): sel is checked against 9 (ja), then "cmp $5; jne .Ltab" sends
 * every value but 5 to the table.  5 is in the middle of [0,9] and cannot be
 * removed from an interval, so the index is [0,9]:
 *     if (sel > 9) return 0; if (sel == 5) return 0x55; jump to LT1[sel]
 * Expected CFG: 10 targets .La0 .. .La9 (.La5 is not reachable at run time but
 * cannot be excluded).  Entries 10 and 11 lead to .Lax0 and .Lax1, code inside
 * the function: a bound too large shows as extra targets; reading the jne as
 * "sel < 5" would lose .La5 .. .La9.
 *
 * jne_top(sel): the same with "cmp $9; jne .Ltab": the table is reached for
 * sel in [0,8], so 9 targets .Lb0 .. .Lb8.  Entry 9 leads to .Lbx9 and entries
 * 10, 11 to .Lbx0, .Lbx1, all code inside the function.
 */
    .text
    .globl jne_mid
    .type jne_mid, @function
    .p2align 4, 0xcc
jne_mid:                          /* edi = sel */
    cmpl $9, %edi
    ja .Ladef
    cmpl $5, %edi
    jne .Latab
    movl $0x55, %eax
    ret
.Latab:
    movl %edi, %eax
    leaq .LT1(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
.La0: movl $0x10, %eax
    ret
.La1: movl $0x11, %eax
    ret
.La2: movl $0x12, %eax
    ret
.La3: movl $0x13, %eax
    ret
.La4: movl $0x14, %eax
    ret
.La5: movl $0x15, %eax
    ret
.La6: movl $0x16, %eax
    ret
.La7: movl $0x17, %eax
    ret
.La8: movl $0x18, %eax
    ret
.La9: movl $0x19, %eax
    ret
.Lax0: movl $0x30, %eax           /* entry 10: not reachable */
    ret
.Lax1: movl $0x31, %eax           /* entry 11: not reachable */
    ret
.Ladef:
    xorl %eax, %eax
    ret
    .size jne_mid, .-jne_mid

    .globl jne_top
    .type jne_top, @function
    .p2align 4, 0xcc
jne_top:                          /* edi = sel */
    cmpl $9, %edi
    ja .Lbdef
    cmpl $9, %edi
    jne .Lbtab
    movl $0x99, %eax
    ret
.Lbtab:
    movl %edi, %eax
    leaq .LT2(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
.Lb0: movl $0x20, %eax
    ret
.Lb1: movl $0x21, %eax
    ret
.Lb2: movl $0x22, %eax
    ret
.Lb3: movl $0x23, %eax
    ret
.Lb4: movl $0x24, %eax
    ret
.Lb5: movl $0x25, %eax
    ret
.Lb6: movl $0x26, %eax
    ret
.Lb7: movl $0x27, %eax
    ret
.Lb8: movl $0x28, %eax
    ret
.Lbx9: movl $0x39, %eax           /* entry 9: not reachable */
    ret
.Lbx0: movl $0x3a, %eax           /* entry 10: not reachable */
    ret
.Lbx1: movl $0x3b, %eax           /* entry 11: not reachable */
    ret
.Lbdef:
    xorl %eax, %eax
    ret
    .size jne_top, .-jne_top

    .section .rodata
    .p2align 2
    .long 0x7fff0000              /* entry -1 of .LT1: not a table entry */
.LT1:
    .long .La0 - .LT1, .La1 - .LT1, .La2 - .LT1, .La3 - .LT1, .La4 - .LT1
    .long .La5 - .LT1, .La6 - .LT1, .La7 - .LT1, .La8 - .LT1, .La9 - .LT1
    .long .Lax0 - .LT1, .Lax1 - .LT1  /* after the table */
    .long 0x7fff0000              /* not a table entry: ends any scan */
.LT2:
    .long .Lb0 - .LT2, .Lb1 - .LT2, .Lb2 - .LT2, .Lb3 - .LT2, .Lb4 - .LT2
    .long .Lb5 - .LT2, .Lb6 - .LT2, .Lb7 - .LT2, .Lb8 - .LT2
    .long .Lbx9 - .LT2, .Lbx0 - .LT2, .Lbx1 - .LT2  /* after the table */
    .long 0x7fff0000              /* not a table entry: ends any scan */

    .section .note.GNU-stack, "", @progbits
