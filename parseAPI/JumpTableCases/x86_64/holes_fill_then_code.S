/* #2682 (a-fill-then-code.S): bounded table; the holes point at int3 fill that runs into the next function's code
 * sel() switches on a 10-value index whose default is unreachable: clang emits one slot per
 * value, and the slots for 3, 6 and 9 (no case) point at the function's end (.Lend).
 * Real targets: .Lc0 .Lc1 .Lc2 .Lc4 .Lc5 .Lc7 .Lc8 (7 distinct). */
    .text
    .globl sel
    .type sel, @function
    .p2align 4, 0xcc
sel:
    movl %edi, %eax
    cmpl $9, %eax              /* bound: index <= 9 */
    ja .Lc0
    leaq .LT(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
.Lc0: movl $10, %eax
    ret
.Lc1: movl $11, %eax
    ret
.Lc2: movl $12, %eax
    ret
.Lc4: movl $14, %eax
    ret
.Lc5: movl $15, %eax
    ret
.Lc7: movl $17, %eax
    ret
.Lc8: movl $18, %eax
    ret
.Lend:                            /* the unreachable default: no code */
    .size sel, .-sel
    int3; int3; int3                /* fill right after the function: .Lend points here */
    .p2align 4, 0xcc              /* int3 fill: the holes point here */
    .globl next_fn
    .type next_fn, @function
next_fn:
    movl $1, %eax
    ret
    .size next_fn, .-next_fn

    .section .rodata
    .p2align 2
.LT:
    .long .Lc0 - .LT, .Lc1 - .LT, .Lc2 - .LT, .Lend - .LT, .Lc4 - .LT
    .long .Lc5 - .LT, .Lend - .LT, .Lc7 - .LT, .Lc8 - .LT, .Lend - .LT
    .long 0x7fff0000              /* not a table entry: ends any scan */

    .section .note.GNU-stack, "", @progbits
