#include "syscalls.h"

uint64_t syscall_send(uint64_t rax, uint64_t rbx, uint64_t rcx, uint64_t rdx){
    uint64_t ret;
    asm volatile(
        "int $0x80\n"
        : "=a"(ret)
        : "a"(rax), "b"(rbx), "c"(rcx), "d"(rdx)
        : "memory"
    );

    return ret;
}