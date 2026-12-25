/*
 * The same switch with 4-byte signed entries (`ldrsw x11, [x9, x8, lsl #2]`), for
 * comparison: the load writes the full register.  `cmp w8, #7; b.hi` bounds the index.
 * (dyninst/dyninst#2705)
 *
 * Expected CFG: f's jump has its 8 cases, read with the bound [0,7].
 */
	.text
	.globl f
	.type f, %function
f:	stp x29, x30, [sp, #-16]!
	mov x29, sp
	mov w8, w0
	cmp w8, #7
	b.hi .Ldef
	adrp x9, T
	add x9, x9, :lo12:T
.Lb:	adr x10, .Lb
	ldrsw x11, [x9, x8, lsl #2]
	add x10, x10, x11
	br x10
.Lc0:	mov w0, #10
	b .Lout
.Lc1:	mov w0, #11
	b .Lout
.Lc2:	mov w0, #12
	b .Lout
.Lc3:	mov w0, #13
	b .Lout
.Lc4:	mov w0, #14
	b .Lout
.Lc5:	mov w0, #15
	b .Lout
.Lc6:	mov w0, #16
	b .Lout
.Lc7:	mov w0, #17
	b .Lout
.Ldef:	mov w0, #0
.Lout:	ldp x29, x30, [sp], #16
	ret
	.size f, .-f
	.section .rodata
	.p2align 2
T:
	.word .Lc0-.Lb
	.word .Lc1-.Lb
	.word .Lc2-.Lb
	.word .Lc3-.Lb
	.word .Lc4-.Lb
	.word .Lc5-.Lb
	.word .Lc6-.Lb
	.word .Lc7-.Lb
	.word 0x7fffffff, 0x7fffffff
