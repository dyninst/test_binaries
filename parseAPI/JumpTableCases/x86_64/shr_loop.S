/* rax starts at 8 and is halved n times (n >= 1); the jump index is
 * rax in [0,4].  Its facts at the loop head converge in four steps:
 * {8}, [4,8], [2,8], [1,8], [0,8].  The loop exit tests rdi, not rax,
 * so no constant is compared with rax.
 * Expected: 5 targets (.Lh0 .. .Lh4); .Lx0 and .Lx1 follow the table. */
    .text
    .globl shr_loop
    .type shr_loop, @function
    .p2align 4, 0xcc
shr_loop:
    movl $8, %eax
    testq %rsi, %rsi
    je .La
    addq $1, %rdx
.La:
    testq %rcx, %rcx
    je .Lb
    addq $1, %rdx
.Lb:
    testq %r9, %r9
    je .Lloop
    addq $1, %rdx
.Lloop:
    shrq $1, %rax
    testq %r10, %r10
    je .Lc
    addq $1, %rdx
.Lc:
    subq $1, %rdi
    jne .Lloop
    leaq .Ltab(%rip), %r8
    jmpq *(%r8,%rax,8)
.Lh0: movl $0x20, %eax
    ret
.Lh1: movl $0x21, %eax
    ret
.Lh2: movl $0x22, %eax
    ret
.Lh3: movl $0x23, %eax
    ret
.Lh4: movl $0x24, %eax
    ret
.Lx0: movl $0x30, %eax
    ret
.Lx1: movl $0x31, %eax
    ret
    .size shr_loop, .-shr_loop

    .section .data.rel.ro, "aw"
    .p2align 3
.Ltab:
    .quad .Lh0, .Lh1, .Lh2, .Lh3, .Lh4
    .quad .Lx0, .Lx1
    .quad 0x7fff0000
    .section .note.GNU-stack, "", @progbits
