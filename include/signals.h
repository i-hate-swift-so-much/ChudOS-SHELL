#pragma once

#include "syscalls.h"

enum SignalIdentifiers{
    SIGCHD
};

void sigreg(enum SignalIdentifiers ident, void* handler);
void sigret();