/*
 * if (x > 3) flag = 1;  g();  switch (x & 7)
 * The two outcomes of `ja` rejoin at .Lm, a block that holds no instruction of the index
 * slice and ends in a call.  Both outcomes reach the jump, so the index is [0,7].
 *
 * Expected CFG: f's jump has its 8 cases.
 */
        .text
        .hidden g
        .globl f
        .type f, @function
f:      push %rbx
        mov %edi, %ebx
        and $7, %ebx
        xor %esi, %esi
        cmp $3, %ebx
        ja .Lm
        mov $1, %esi
.Lm:    mov %esi, %edi
        call g
        mov %ebx, %eax
        lea T(%rip), %rdx
        movslq (%rdx,%rax,4), %rax
        add %rdx, %rax
        jmp *%rax
.Lc0:   mov $10, %eax
        pop %rbx
        ret
.Lc1:   mov $11, %eax
        pop %rbx
        ret
.Lc2:   mov $12, %eax
        pop %rbx
        ret
.Lc3:   mov $13, %eax
        pop %rbx
        ret
.Lc4:   mov $14, %eax
        pop %rbx
        ret
.Lc5:   mov $15, %eax
        pop %rbx
        ret
.Lc6:   mov $16, %eax
        pop %rbx
        ret
.Lc7:   mov $17, %eax
        pop %rbx
        ret
        .size f, .-f
        .type g, @function
g:      ret
        .size g, .-g
        .section .rodata
        .p2align 2
T:      .long .Lc0-T, .Lc1-T, .Lc2-T, .Lc3-T, .Lc4-T, .Lc5-T, .Lc6-T, .Lc7-T
        .long 0x7fffffff, 0x7fffffff
