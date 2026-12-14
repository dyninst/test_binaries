/* A local ifunc, impl, called through its PLT stub: ld puts an IRELATIVE
   relocation for it in .rela.plt, with no symbol (index 0) and the resolver's
   address as its addend.  unnamed_marker is an exported object whose name
   clear_dynsym_name.py clears after linking, so that the library has an unnamed
   dynamic symbol, as some linkers' section symbols are.  Never run.  The
   .file line keeps the name of gcc's preprocessed temporary out of .symtab, so
   the library rebuilds byte for byte. */
	.file	"irelative.S"
	.text
	.p2align 4
	.type	impl_resolver, @function
impl_resolver:
	leaq	impl_body(%rip), %rax
	ret
	.size	impl_resolver, .-impl_resolver

	.p2align 4
	.type	impl_body, @function
impl_body:
	movl	$42, %eax
	ret
	.size	impl_body, .-impl_body

	.type	impl, @gnu_indirect_function
	.set	impl, impl_resolver

	.globl	caller
	.p2align 4
	.type	caller, @function
caller:
	jmp	impl@PLT
	.size	caller, .-caller

	.data
	.globl	unnamed_marker
	.type	unnamed_marker, @object
	.size	unnamed_marker, 4
unnamed_marker:
	.long	7
	.section	.note.GNU-stack,"",@progbits
