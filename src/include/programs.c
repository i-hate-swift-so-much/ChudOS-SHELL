#include "programs.h"

pid_t fork(){
    return syscall_send(0x04, 0, 0, 0);
}

void execve(int fd, void* argv){
    syscall_send(0x05, (uint64_t)argv, 0, fd);
}

int wait(pid_t pid, enum ChildWaitReasons Reason){
    int ret = syscall_send(0x06, pid, 0, Reason);
    return ret;
}

void exit(int code){
    syscall_send(0x00, code, 0, 0);
}