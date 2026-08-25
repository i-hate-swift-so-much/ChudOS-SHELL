#include "stdout.h"

int abs(int n){
    if(n < 0){return n*-1;}
    return n;
}

void write(uint64_t descriptor, void* buffer, size_t count){
    // rax = 2 (write)
    // rbx = buffer
    // rcx = count (in bytes)
    // rdx = descriptor
    syscall_send(2, (uint64_t)buffer, count, descriptor);
}

int getdents(struct dent* buffer, uint64_t buffer_len, fd_t descriptor){
    // GETDENTS
    // 0x0C
    return syscall_send(0x0C, (uint64_t)buffer, buffer_len, descriptor);
}

void int_to_buffer(int n, char* buffer, size_t buffer_size){
    bool pos = n > 0;

    n = abs(n);
    int temp = n;

    size_t len = 0;
    while(temp > 0){
        len++;
        temp/=10;
    }

    if(buffer_size < len+1){
        return;
    }

    if(n == 0){
        buffer[0] = '0';
        buffer[1] = '\0';
        return;
    }

    if(pos){
        //positive
        for(int i = len-1; i >= 0; i--){
            buffer[i] = '0'+(n % 10);
            n/=10;
        }
        buffer[len] = '\0';
    }else{
        if(buffer_size < len+2){
            buffer[0] = '?';
            buffer[1] = '\0';
            return;
        }
        //negative
        for(int i = len-1; i >= 0; i--){
            buffer[i+1] = '0'+(n % 10);
            n/=10;
        }
        buffer[0] = '-';
        buffer[len+1] = '\0';
    }
}

fd_t open(void* buffer){
    // rax = 1 (open)
    // rbx = directory address (null terminated)
    uint64_t fd = syscall_send(1, (uint64_t)buffer, 0, 0);
    return (fd_t)fd;
}

void close(fd_t fd){
    syscall_send(0x07, 0, 0, fd);
}

void read(uint64_t descriptor, void* buffer, size_t count){
    // rax = 3 (read)
    // rbx = buffer
    // rcx = count (in bytes)
    // rdx = descriptor
    syscall_send(3, (uint64_t)buffer, count, descriptor);
}

void setwfd(int fd){
    // rax = 0x0A (set working file descriptor)
    // rdx = descriptor
    syscall_send(0x0A, 0, 0, fd);
}

fd_t getwfd(){
    // rax = 0x0B (get working file descriptor)
    return syscall_send(0x0B, 0, 0, 0);
}

void get_sysinfo(struct sysinfo* info){
    // rax = 0x0D
    // rbx = pointer to a sysinfo struct
    syscall_send(0x0D, (uint64_t)info, 0, 0);
}