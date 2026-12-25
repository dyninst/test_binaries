/* #2625 variant: branches into a function that has no symbol.  .Lhelper is only known
 * as the target of a call in user(), so Dyninst creates a function there (not from a symbol).
 * jmp_nosym jumps to it directly; table_nosym reaches it through a jump-table slot.  Both
 * load %rdi first, and .Lhelper reads %rdi: %rdi is live before each branch.
 */
.text
.globl user, jmp_nosym, table_nosym
.hidden user, jmp_nosym, table_nosym

.type user, @function
user:
    sub $8, %rsp
    call .Lhelper
    add $8, %rsp
    ret
.size user, .-user

.Lhelper:                         /* no symbol */
    mov (%rdi), %eax
    ret

.type jmp_nosym, @function
jmp_nosym:
    mov (%rdi), %rdi
    jmp .Lhelper
.size jmp_nosym, .-jmp_nosym

.type table_nosym, @function
table_nosym:
    mov (%rdi), %rdi
    cmp $1, %rsi
    ja .Ldefault
    lea .Ltable(%rip), %rax
    movslq (%rax,%rsi,4), %rcx
    add %rax, %rcx
    jmp *%rcx
.Lcase0:
    xor %eax, %eax
    ret
.Ldefault:
    mov $1, %eax
    ret
.size table_nosym, .-table_nosym

.section .rodata
.balign 4
.Ltable:
    .long .Lcase0 - .Ltable
    .long .Lhelper - .Ltable

.section .note.GNU-stack, "", @progbits
