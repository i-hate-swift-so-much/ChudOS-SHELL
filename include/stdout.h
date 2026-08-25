#pragma once

#include "stdint.h"
#include "stddef.h"
#include "stdbool.h"

#include "syscalls.h"

#define STD_IN_FD 0
#define STD_OUT_FD 1

#define fd_t int

struct sysinfo{
    size_t sys_mem_total;
    size_t sys_mem_avl;
    size_t sys_mem_used;
    size_t your_mem_size;
    uint8_t cpu_
};

struct dent{
    char Name[128];
    size_t NameLen;
    uint8_t Flags;
};

void int_to_buffer(int n, char* buffer, size_t buffer_size);


int getdents(struct dent* buffer, uint64_t buffer_len, fd_t descriptor);
int open(void* buffer);
void close(fd_t fd);

void write(uint64_t descriptor, void* buffer, size_t count);
void read(uint64_t descriptor, void* buffer, size_t count);

void get_sysinfo(struct sysinfo* info);

void setwfd(int fd);
fd_t getwfd();