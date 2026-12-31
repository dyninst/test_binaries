Small jump-table cases for ParseAPI (PIC shared objects, never run), one directory per
architecture of the code in them.

Each `<arch>/<name>.so` is built from the `.S` beside it with
`gcc -shared -nostdlib -Wl,--build-id=none -o <name>.so <name>.S` (x86_64: gcc 8.5.0,
GNU as 2.30; aarch64: the gcc of Ubuntu 20.04). The comment at the top of each `.S` gives the layout and the expected CFG.
The umbrella issue is dyninst/dyninst#2688.

## x86_64

| binary | issue | mimics | a correct parse |
|---|---|---|---|
| `search_loop` | #2706 | `lzma_properties_decode` of liblzma 5.2.4, jump `0xb209`: a search over 9 records, the table indexed by the loop counter, exit test `!= 9` | the jump has exactly its 9 targets, whatever the order of heap addresses |
| `search_loop_long` | #2706 | the same with 40 records, more than the bound analysis visits a node | 40 targets |
| `count_down` | #2706 | none (counterexample): a counter going down from 20 with the exit test `!= 9` | its 11 targets |
| `step_two` | #2706 | none (counterexample): a counter stepping by 2 from 0 with `!= 9`, which it never equals | no target lost: at least its 12 |
| `jne_not_loop` | #2706 | none (counterexample): `cmp; jne` that is not a loop exit, with the constant inside the range (`jne_mid`) and at its top (`jne_top`) | `jne_mid` 10 targets, `jne_top` 9 |
| `shr_loop` | #2706 | none (counterexample): `rax` starts at 8 and is halved in a loop whose exit tests another register, so no constant is compared with it; the jump index is `rax` in [0,4] | its 5 targets, not the 2 handlers after the table |
| `xchg_reg_first` | #2706 | none: bound check, then `xchg %rcx,%rdx` (87 /r), then a test of the xchg's other output; the index is in the other register | the jump has 5 targets |
| `xchg_reg_second` | #2706 | none: the same with the operands written the other way, `xchg %rdx,%rcx` | the jump has 7 targets |
| `xchg_rax_in` | #2706 | none: the short form `xchg %rax,%rcx` (48 91); the checked index is in `%rax` | the jump has 3 targets |
| `xchg_rax_out` | #2706 | none: the short form; the index ends up in `%rax` | the jump has 6 targets |
| `xchg_mem_into` | #2706 | none: `xchg %rcx,-8(%rsp)` moves the checked index into a stack slot, which is loaded back for the table | the jump has 9 targets |
| `xchg_mem_from` | #2706 | none: the checked index is stored in a stack slot and `xchg` brings it into `%rcx` | the jump has 10 targets |
| `xchg_alias_out` | #2711 | none: `mov %rdi,%rdx`, check `%rdi`, `xchg %rdx,%rcx`, index `%rcx` | the jump has 11 targets |
| `xchg_alias_out32` | #2711 | none: the same with 32-bit registers, `xchg %edx,%ecx` | the jump has 13 targets |
| `xchg_alias_stale` | #2711 | none: as `xchg_alias_out`, but indexed by `%rdx`, the unchecked value after the xchg | no bound: 14 targets (the 12 entries and the 2 after the table) |
| `xchg_alias_after` | #2711 | none: `mov %rdi,%rdx`, `xchg %rdx,%rcx`, then check `%rdi`, index `%rcx` | the jump has 14 targets |
| `xchg_alias_after_stale` | #2711 | none: as `xchg_alias_after`, but indexed by `%rdx`, the unchecked value | no bound: 17 targets (the 15 entries and the 2 after the table); 15 is an unsound bound |
| `byte_add_wraps` | #2766 | the neighbouring jumps of libclang-10 `dataTraverseNode`, `0xddd175` and `0xddfdc7`: an index that is a byte plus a constant in 8 bits. Three jumps with their tables in the order C, A, B: `byte_add_sign_bit` (byte + 0x80, table C, 256 entries), `byte_add_wraps` (byte + 0x7e, table A, 4 entries, no range check), `byte_index` (the byte, table B, 256 entries) | `byte_add_sign_bit` 256 targets, `byte_add_wraps` 4, `byte_index` 256; a read of A from slot 0x7e lands in B and cuts it short |
| `sub_one_32bit` | #2766 | none: `cmpl $9; ja; subl $1`, so index 0 wraps to 0xffffffff, which does not occur | the jump has 9 targets, not the 32 entries of its table |
| `sub_after_upper_check` | #2766 | /usr/bin/perl 5.30, jump `0xa99ab`: `cmpb $0x2d,%dil; ja; subl $0x21,%edi; movzbl %dil,%edi`; the compiler knows `%dil` is at least 0x21 | the jump has 13 targets, not the 64 entries of its table |
| `lea_after_lower_check` | #2766 | libipt.so.2.0.1, jump `0xa4ee`: `cmpb $0x99,%cl; jbe; leal 0x66(%rcx),%edx; movzbl %dl,%edx`, which wraps 0x9a..0xff to 0..0x65 | the jump has 102 targets, from the start of its table |
| `word_index` | #2766 | none: the 16-bit form of `sub_after_upper_check`, `cmpw $0x1005,%di; ja; subw $0x1000,%di; movzwl %di,%edi` | the jump has 6 targets, not the 32 entries of its table |
| `sign_extended_byte` | #2766 | the sign extension of a byte in libLLVM-10 `ms_demangle`, jump `0x87ba75` (`movsbl 0x1(%r14),%ebp; add $0xffffffcf,%ebp`): here `movsbq (%rdi),%rax; addq $0x80,%rax`, no range check | the jump has 256 targets, slots 0..255, not from slot 0x80 on |
| `sign_extended_byte_checked` | #2766 | none: `cmpb $5,%dil; ja; movsbl %dil,%eax` | the jump has 6 targets |
| `high_byte` | #2766 | none: `cmpl $0x3ff,%eax; ja; movzbl %ah,%eax`, the second byte of the checked value | the jump has 4 targets, not the 32 entries of its table |
| `wide_check_narrow_use` | #2766 | none: `cmpq $0x20,%rax; ja; cmpq $0x10,%rax; jbe; movzbl %al,%edx`; the check next to the jump bounds `%rax` only from below | the jump has 16 targets, slots 0x11..0x20, not the whole table |
| `call_return` | #2699 | `(anonymous namespace)::PEIImpl::run` of TensorFlow 2.21's `libtensorflow_cc.so.2`, jump `0x2b232b20`: index = length returned in rdx by `llvm::Attribute::getValueAsString`, minus 3; rdx holds 0x13 before the call | `f`'s jump has 4 targets |
| `callee_saved` | #2699 | none (guards the fix): index in `%rbx`, which a callee preserves, range-checked before a call | `f`'s jump has exactly its 4 targets; two entries after the table lead to code, so a lost bound gives 6 |
| `syscall_rax` | #2699 | none: index = the return value of a system call in `%rax`, minus 36; `%rax` holds the call number 39 before it | `f`'s jump has 4 targets |

## aarch64

| binary | issue | mimics | a correct parse |
|---|---|---|---|
| `call_return` | #2699 | the x86_64 `call_return`: index = the value a call returns in `w0`, minus 16; `w0` holds 19 before the call | `f`'s jump has 4 targets |
| `callee_saved` | #2699 | the x86_64 `callee_saved`: index in `w19`, which a callee preserves, range-checked before a call | `f`'s jump has exactly its 4 targets; two entries after the table lead to code, so a lost bound gives 6 |
