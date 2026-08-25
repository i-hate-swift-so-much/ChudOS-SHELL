#pragma once

#include "stddef.h"
#include "syscalls.h"

typedef unsigned long long pid_t;

enum ChildWaitReasons{
    CHILD_WAIT_EXIT,
    CHILD_WAIT_WAIT,
    CHILD_WAIT_OPEN,
    CHILD_WAIT_WRITE,
    CHILD_WAIT_READ
};

pid_t fork();
void execve(int fd, void* argv);
int wait(pid_t pid, enum ChildWaitReasons Reason);
void exit(int code);