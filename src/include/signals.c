#include "signals.h"

void sigreg(enum SignalIdentifiers ident, void* handler){
    syscall_send(0x0E, ident, (uint64_t)handler, 0);
}

void sigret(){
    syscall_send(0x0F, 0, 0, 0);
}