# The over-read cascade of #2621, one level: an over-read slot lands between a jump's bound and the jump, and the
# jump's table base is set in an earlier block (x86_64, PIC).
#
#   fl reads its table TL with an index it never bounds, so the parser reads past TL's
#   4 entries into TV.  TV[0], taken relative to TL, is .Lv_c0 - 16 = .Lv_movs: the
#   movslq of fv's dispatch, after fv's `and $3`.  fl's frame (largest hint gap, so it
#   runs first) parses [.Lv_movs, .Lv_jmp] as its own block and analyses fv's jump there:
#   the only way into that block is an indirect edge, and the base %r11 is set by the
#   `lea TV` in fv's entry block, which fl's frame never sees.  TV[1] relative to TL is
#   .Lv_c0 + 7, two zero bytes (junk), so fl's read stops there.
#
#   Expected CFG: the jump at .Lv_jmp has exactly the 4 targets .Lv_c0..3; fl's jump
#   has exactly .Lfl_c0..3.  Bug: fv's jump resolves to the sink only.

        .text
        .hidden fl, fv

        .globl  fl
        .type   fl, @function
        .p2align 4
fl:
        lea     TL(%rip), %rcx
        movslq  (%rcx,%rdi,4), %rax     # %rdi is never bounded
        add     %rcx, %rax
        jmp     *%rax
.Lfl_c0: mov    $10, %eax
        jmp     .Lfl_spin
.Lfl_c1: mov    $11, %eax
        jmp     .Lfl_spin
.Lfl_c2: mov    $12, %eax
        jmp     .Lfl_spin
.Lfl_c3: mov    $13, %eax
.Lfl_spin:                              # fl never returns: a RETURN status would end its
        pause                           # frame's run before it reaches the over-read target
        jmp     .Lfl_spin
        .skip   0x300                   # largest hint gap: fl's frame runs first
        .size   fl, .-fl

        .globl  fv
        .type   fv, @function
        .p2align 4
fv:
        push    %rbx
        lea     TV(%rip), %r11          # the base, set once in the entry block
        test    %edi, %edi
        jne     .Lv_disp
        xor     %eax, %eax
        pop     %rbx
        ret
        .p2align 4
.Lv_disp:
        movzbl  (%rsi), %eax            # 3 bytes
        and     $3, %eax                # 3 bytes: the real bound, 0..3
.Lv_movs:
        movslq  (%r11,%rax,4), %rax     # 4 bytes
        add     %r11, %rax              # 3 bytes
.Lv_jmp:
        jmp     *%rax                   # 2 bytes
        .fill   7, 1, 0x90              # .Lv_c0 = .Lv_movs + 16
.Lv_c0: mov     $20, %eax               # 5
        pop     %rbx                    # 1
        ret                             # 1
        .word   0                       # .Lv_c0 + 7 = .Lv_c1 - 16: junk, ends fl's read
        .fill   14, 1, 0x90
.Lv_c1: mov     $21, %eax
        pop     %rbx
        ret
.Lv_c2: mov     $22, %eax
        pop     %rbx
        ret
.Lv_c3: mov     $23, %eax
        pop     %rbx
        ret
        .size   fv, .-fv

        .section .rodata
        .p2align 2
TL:     .long   .Lfl_c0 - TL, .Lfl_c1 - TL, .Lfl_c2 - TL, .Lfl_c3 - TL
TV:     .long   .Lv_c0 - TV, .Lv_c1 - TV, .Lv_c2 - TV, .Lv_c3 - TV
        .long   0x7fffffff, 0x7fffffff  # not code: every read stops here

        .section .note.GNU-stack,"",@progbits
