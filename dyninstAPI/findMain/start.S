/*
 * findMain test binaries for aarch64.  Each is a tiny executable whose _start
 * hands main to __libc_start_main in x0 the way an aarch64 _start does,
 * selected by FORM_<name>:
 *
 *   FORM_adrp            adrp x0, main; add x0, x0, :lo12:main     (main itself; glibc does this for __wrap_main)
 *   FORM_literal         ldr  x0, =main                            (crt1.o, glibc 2.26 and earlier)
 *   FORM_movz            movz x0, #:abs_g3:main; movk x0, ... x3   (crt1.o without static PIE, glibc 2.27 on)
 *   FORM_wrap_main       x0 = __wrap_main:  b main                 (static-PIE crt1.o, glibc 2.27 to 2.32)
 *   FORM_wrap_main_bti   x0 = __wrap_main:  bti c; b main          (static-PIE crt1.o, glibc 2.33 and 2.42 on;
 *                                                                  2.34 to 2.41 when built with BTI)
 *   FORM_not_glibc       _start passes a string, not main, to the first call
 *   FORM_tail_main       as FORM_movz, but main is only a tail call (bti c; b real_main),
 *                        placed after a function as crti.o's call_weak_fn would be
 *
 * All are linked as static non-PIE executables.  None of them is meant to run.
 * The .file line keeps gcc's temporary object name out of .symtab, so a rebuild
 * gives the same bytes.
 */
	.file	"start.S"
	.text
	.globl	_start
	.type	_start, %function
_start:
	mov	x29, #0
	mov	x30, #0
	mov	x5, x0
	ldr	x1, [sp]
	add	x2, sp, #8
	mov	x6, sp
#if defined(FORM_adrp)
	adrp	x0, main
	add	x0, x0, :lo12:main
#elif defined(FORM_literal)
	ldr	x0, =main
#elif defined(FORM_movz) || defined(FORM_tail_main)
	movz	x0, #:abs_g3:main
	movk	x0, #:abs_g2_nc:main
	movk	x0, #:abs_g1_nc:main
	movk	x0, #:abs_g0_nc:main
#elif defined(FORM_wrap_main) || defined(FORM_wrap_main_bti)
	adrp	x0, __wrap_main
	add	x0, x0, :lo12:__wrap_main
#elif defined(FORM_not_glibc)
	adrp	x0, message
	add	x0, x0, :lo12:message
	bl	write_message
	mov	x0, #0
#else
#error "no FORM_ selected"
#endif
	mov	x3, #0
	mov	x4, #0
	bl	__libc_start_main
	bl	abort_here
#if defined(FORM_literal)
	.ltorg
#endif
#if defined(FORM_wrap_main) || defined(FORM_wrap_main_bti)
	.type	__wrap_main, %function
__wrap_main:
#if defined(FORM_wrap_main_bti)
	hint	#34		// bti c
#endif
	b	main
#endif

#if defined(FORM_tail_main)
	.type	call_weak_fn, %function
call_weak_fn:
	ret

	.globl	main
	.type	main, %function
main:
	hint	#34		// bti c
	b	real_main

	.type	real_main, %function
real_main:
#else
	.globl	main
	.type	main, %function
main:
#endif
	mov	x0, #0
	ret

	.type	__libc_start_main, %function
__libc_start_main:
	ret

	.type	abort_here, %function
abort_here:
	b	abort_here

	.type	write_message, %function
write_message:
	ret

	.section .rodata
message:
	.asciz	"not main"
