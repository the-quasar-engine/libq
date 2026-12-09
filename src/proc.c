#include "quasar/proc.h"
#include "quasar/types.h"
#include "syscall.h"

_Noreturn void exit(int status) {
    __q_syscall1((void*)SYS_EXIT, (void*)(size_t)status);
    Q_UNREACHABLE();
}
