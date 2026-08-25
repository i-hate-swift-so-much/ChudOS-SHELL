.section .text
    .global _start
    .extern main

    _start:
        popq %rdi
        movq %rsp, %rsi
        callq main
        pushq %rax

        movq $0, %rax
        popq %rbx
        movq $0, %rcx
        movq $0, %rdx
        int $0x80