Small jump-table and tail-call cases for ParseAPI (PIC shared objects, never run), one
directory per architecture of the code in them. There are `x86_64/` and `aarch64/`. A case from
LLVM's AArch64 or RISC-V backend is still x86_64 code: the directory names the architecture
of the binary, not of the compiler source it came from.

Each `<arch>/<name>.so` is built from the `.S` beside it with
`gcc -shared -nostdlib -Wl,--build-id=none -o <name>.so <name>.S` (x86_64: gcc 8.5.0,
GNU as 2.30; aarch64: the gcc of Ubuntu 20.04; the four table-entry-size cases: gcc 13.3.0, GNU as 2.42).
The comment at the top of each `.S` gives the layout and the expected CFG. Most cases
reduce a pattern first seen in `libtensorflow_cc.so.2` (TensorFlow 2.21, clang, its
bundled LLVM); the table names the function. Addresses are those of that library.
The umbrella issue is dyninst/dyninst#2688.

`record_reread` and `sink_sources` are copies of `../JumpTableReread/jt_reread` and
`../SinkEdgeCleanup/jt_sink` (paths from this directory), which stay where they are for the tests that already use them.
The two are byte-identical to those files, which were built with gcc 15.2.0.
Both depend on the parse order and need a serial parse (`OMP_NUM_THREADS=1`).

## x86_64

| binary | issue | mimics | a correct parse |
|---|---|---|---|
| `bound_through_table` | #2683 | `X86ELFObjectWriter::getRelocType`, jump `0x2ad06fed` (30 slots, reached through a first table) | `sel`'s second jump has all 30 slots, 6 distinct targets |
| `bound_through_table_contig` | #2683 | same function; the two constants are adjacent (7, 8) | as above |
| `record_reread` | #2690 | a table read twice with different extents, as `getShuffleCost`'s jump `0x2acdc49f`, whose record kept 16 entries past its table | `fb`'s jump has exactly its 4 targets in `fb` |
| `sink_sources` | #2691 | an over-read target whose block ends in a sink edge (378 stale sink sources in TensorFlow 2.20) | after the trim, the sink has no source edge from the deleted block |
| `trim_stride` | #2689 | same function: the scan of its table runs into the next one, at `0xd265750` | no edge from `.LT2`'s jump into `other_switch` |
| `overread` | #2621 | any unbounded table followed by another; in TensorFlow 146-168 such edges per parse | `lookup`'s jump has 4 targets, none in `dispatch` |
| `cascade` | #2621 | `DecodePaddedRawOp<bfloat16>::Compute`, jumps `0x1ffabc56` and `0x1ffaba45` (tables `0x9243fac`, `0x9243fbc`), over-read from `DecodePaddedRawOp<long>`'s `0x1ffab1a9` | `fl`'s jump has 4 targets in `fl`; both of `fv`'s jumps have 4 |
| `cascade_one_level` | #2621 | the same, with one over-read step instead of two | `fl` 4 targets, `fv` 4 |
| `biased_base` | #2621 | none (counterexample for a cut at every `lea` target: a base with the index offset folded in) | `f1` 8 targets, `f2` 4 |
| `data_pointer` | #2621 | none (counterexample: a `lea` into a table used as data) | `f1` 8 targets |
| `folded_offset` | #2621 | none (counterexample: `movslq -4(base,i,4)`, the read starts below the base) | `f1` 4 targets, `f2` 6 |
| `call_return` | #2699 | `(anonymous namespace)::PEIImpl::run`, jump `0x2b232b20`: index = length returned in rdx by `llvm::Attribute::getValueAsString`, minus 3 | `f`'s jump has 4 targets |
| `escaped_slot` | #2700 | `llvm::canConvertToMinOrMaxIntrinsic`, jump `0x2e2a9672`: index from a stack slot a lambda writes through its address | `f`'s jump has 4 targets |
| `rejoined_branch` | #2703 | none (found by reading the bound analysis): `if (x <= 3) flag = 1; g(flag); switch (x & 7)` | `f`'s jump has its 8 targets |
| `holes_fill_then_code` | #2682 | `getRelocType`: unreachable-default slots point at the int3 fill at `0x2ad074bd` | `sel` has its 7 real targets and no edge into the fill or the next function |
| `holes_fill_at_text_end` | #2682 | the same, with no range check and the fill at the end of `.text` | as above |
| `holes_no_fill` | #2682 | the same, with no fill: the hole is the next function's entry | as above; the hole is not a tail call |
| `slot_tail_call` | #2692 | a table slot at another function's entry (clang merges a case with a tail call) | that slot's edge is a tail call; the callee is not part of the function |
| `reread_tail_call` | #2693 | the same, where only the value-driven re-read finds the slot | the edge to `target_fn` is a tail call |
| `liveness_tail_call` | #2694 | `llvm::ConstantRange::~ConstantRange`, which ends in `jne operator delete[]@plt` | `%rdi` is live before each branch into `callee` |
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
| `liveness_tail_call_nosym` | #2694 | the same, into a function with no symbol | `%rdi` is live before each branch |
| `plt_noreturn` | #2695 | a call through the library's own PLT stub to a function that never returns | no fall-through after `call fatal@PLT`; `victim` is not part of `caller` |

## aarch64

Written by hand in the forms clang gives a switch. `call_return` and `callee_saved` are not
reduced from a real binary. The four table cases follow jumps of the aarch64
`libtensorflow_cc.so.2` (TensorFlow 2.21, PyPI wheel), where clang stores most tables with
1- or 2-byte entries: the entry is the distance from an `adr` anchor to the case, in instructions.

| binary | issue | mimics | a correct parse |
|---|---|---|---|
| `call_return` | #2699 | the x86_64 `call_return`: index = the value a call returns in `w0`, minus 16; `w0` holds 19 before the call | `f`'s jump has 4 targets |
| `callee_saved` | #2699 | none (guards the fix): index in `w19`, which a callee preserves, range-checked before a call | `f`'s jump has exactly its 4 targets; two entries after the table lead to code, so a lost bound gives 6 |
| `halfword_table` | #2705 | `br x10` at `0xe978030`: `cmp; b.hi`, then `adr; ldrh w11, [x9, x8, lsl #1]; add x10, x10, x11, lsl #2` | `f`'s jump has its 8 targets |
| `byte_table` | #2705 | the same with 1-byte entries (`ldrb w11, [x9, x8]`) | `f`'s jump has its 8 targets |
| `halfword_table_masked` | #2705 | `halfword_table` with the index bounded by `and w8, w0, #7` | `f`'s jump has its 8 targets, none of them the instructions after the `adr` |
| `word_table` | #2705 | the same switch with 4-byte entries (`ldrsw`), for comparison | `f`'s jump has its 8 targets, read with the bound [0,7] |
