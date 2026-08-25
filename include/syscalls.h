#pragma once

#include "stddef.h"
#include "stdint.h"

uint64_t syscall_send(uint64_t rax, uint64_t rbx, uint64_t rcx, uint64_t rdx);