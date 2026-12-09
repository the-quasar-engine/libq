#ifndef q_syscall_h
#define q_syscall_h

#include "syscallno.h"

#if defined(__GNUC__) || defined(__clang__)
    #define Q_UNREACHABLE() __builtin_unreachable()
#else
    #define Q_UNREACHABLE() ((void)0)
#endif

void* __q_syscall1(void* number, void* arg1);
void* __q_syscall3(void* number, void* arg1, void* arg2, void* arg3);

#endif