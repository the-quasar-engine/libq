#include "quasar/io.h"
#include "syscall.h"


ssize_t write(int fd, void const* data, size_t nbytes) {
    return (ssize_t) __q_syscall3((void*)SYS_WRITE, (void*)(ssize_t)fd, (void*)data, (void*)nbytes);
}

ssize_t read(int fd, void *buf, size_t count){
    return (ssize_t) __q_syscall3((void*)SYS_READ, (void*)(ssize_t)fd, (void*)buf, (void*)count);
}
