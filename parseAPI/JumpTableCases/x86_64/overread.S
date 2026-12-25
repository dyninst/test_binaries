/* #2621: an unbounded table read runs into the next table.
 * lookup() indexes .LT with a value loaded from memory and never range-checks it, so no
 * bound is found and ReadTable scans up to 256 slots.  .LT has 4 real slots; .LT2 follows
 * it directly.  .LT2 belongs to dispatch(), which gets the table base as an argument
 * from use_dispatch(), so dispatch's jump is never resolved, .LT2 is never recorded as a
 * table, and finalize_jump_tables cannot trim at its start.  Read relative to .LT, .LT2's
 * slots point 16 bytes before dispatch()'s cases: into its nop run.
 */
    .text
    .globl lookup
    .type lookup, @function
    .p2align 4, 0xcc
lookup:
    movl (%rdi), %eax             /* index from memory, no check */
    leaq .LT(%rip), %rcx
    movslq (%rcx,%rax,4), %rax
    addq %rcx, %rax
    jmpq *%rax
.Ll0: movl $1, %eax
    ret
.Ll1: movl $2, %eax
    ret
.Ll2: movl $3, %eax
    ret
.Ll3: movl $4, %eax
    ret
    .size lookup, .-lookup

    .globl dispatch
    .type dispatch, @function
    .p2align 4, 0xcc
dispatch:                         /* dispatch(idx, table): the table base is an argument */
    cmpl $3, %edi
    ja 1f
    movl %edi, %eax
    movslq (%rsi,%rax,4), %rax
    addq %rsi, %rax
    jmpq *%rax
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
.Ls0: movl $10, %eax
    ret
.Ls1: movl $11, %eax
    ret
.Ls2: movl $12, %eax
    ret
.Ls3: movl $13, %eax
    ret
1:  xorl %eax, %eax
    ret
    .size dispatch, .-dispatch

    .globl use_dispatch
    .type use_dispatch, @function
    .p2align 4, 0xcc
use_dispatch:
    leaq .LT2(%rip), %rsi         /* the only reference to .LT2 */
    jmp dispatch
    .size use_dispatch, .-use_dispatch

    .section .rodata
    .p2align 2
.LT:
    .long .Ll0 - .LT, .Ll1 - .LT, .Ll2 - .LT, .Ll3 - .LT
.LT2:
    .long .Ls0 - .LT2, .Ls1 - .LT2, .Ls2 - .LT2, .Ls3 - .LT2
    .long 0x7fff0000              /* not a table entry: ends any scan */

    .section .note.GNU-stack, "", @progbits
