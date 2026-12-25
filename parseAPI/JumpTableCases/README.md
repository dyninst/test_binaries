Small jump-table cases for ParseAPI (PIC shared objects, never run), one directory per
architecture of the code in them.

Each `<arch>/<name>.so` is built from the `.S` beside it with
`gcc -shared -nostdlib -Wl,--build-id=none -o <name>.so <name>.S` (x86_64: gcc 15.2.0,
GNU as 2.30). The comment at the top of each `.S` gives the layout and the expected CFG.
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
