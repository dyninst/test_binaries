/* #2639: a call to a non-returning function of the same library, made through its PLT stub.
 * All functions have default visibility, so the linker routes the calls through PLT stubs
 * whose jump slots bind to the definitions in this library.  fatal() calls abort() and never
 * returns.  caller() calls ok() and then fatal(); nothing follows the call to fatal, so its
 * return address is the entry of victim().  tailer() tail-calls fatal through the stub.
 * Right: no fall-through edge after `call fatal@PLT`, victim() not part of caller(),
 * and fatal and tailer NORETURN; ok() returns.
 */
    .text
    .globl ok, fatal, caller, victim, tailer
    .type ok, @function
    .p2align 4, 0xcc
ok:
    ret
    .size ok, .-ok

    .type fatal, @function
    .p2align 4, 0xcc
fatal:
    subq $8, %rsp
    call abort@PLT
    .size fatal, .-fatal

    .type caller, @function
    .p2align 4, 0xcc
caller:
    subq $8, %rsp
    call ok@PLT
    call fatal@PLT
    .size caller, .-caller
    .type victim, @function       /* no alignment: starts at caller's return address */
victim:
    movl $42, %eax
    ret
    .size victim, .-victim

    .type tailer, @function
    .p2align 4, 0xcc
tailer:
    jmp fatal@PLT
    .size tailer, .-tailer

    .section .note.GNU-stack, "", @progbits
