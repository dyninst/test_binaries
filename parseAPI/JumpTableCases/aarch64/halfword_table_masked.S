/*
 * halfword_table with the index bounded by `and w8, w0, #7` instead of a compare and
 * branch.  Without the table load the target reads as anchor + index * 4, and a parser that
 * accepts that form makes an edge to each instruction after the `adr`.
 * (dyninst/dyninst#2705)
 *
 * Expected CFG: f's jump has its 8 cases and no other target.
 */
	.text
	.globl f
	.type f, %function
f:	stp x29, x30, [sp, #-16]!
	mov x29, sp
	and w8, w0, #7
	adrp x9, T
	add x9, x9, :lo12:T
.Lb:	adr x10, .Lb
	ldrh w11, [x9, x8, lsl #1]
	add x10, x10, x11, lsl #2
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
	.p2align 1
T:
	.hword (.Lc0-.Lb)>>2
	.hword (.Lc1-.Lb)>>2
	.hword (.Lc2-.Lb)>>2
	.hword (.Lc3-.Lb)>>2
	.hword (.Lc4-.Lb)>>2
	.hword (.Lc5-.Lb)>>2
	.hword (.Lc6-.Lb)>>2
	.hword (.Lc7-.Lb)>>2
	.hword 0x7fff, 0x7fff
