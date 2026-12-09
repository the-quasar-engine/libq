#include <quasar/io.h>
#include <quasar/proc.h>

__attribute__((noreturn, force_align_arg_pointer))
void _start(void) {
    char name[16] = {};

    write(1, "What is your name? ", 19);
    read(0, name, sizeof(name) - 1);

    write(1, "Hello, ", 7);
    write(1, name, sizeof(name) - 1);

    exit(0);
}
