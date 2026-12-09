.section .text

.global __q_syscall1
.type __q_syscall1, @function

__q_syscall1:
    movq %rdi, %rax
    movq %rsi, %rdi

    syscall
    ret

.size __q_syscall1, .-__q_syscall1

.global __q_syscall2
.type __q_syscall2, @function

__q_syscall2:
    movq %rdi, %rax
    movq %rsi, %rdi
    movq %rdx, %rsi

    syscall
    ret

.size __q_syscall2, .-__q_syscall2

.global __q_syscall3
.type __q_syscall3, @function

__q_syscall3:
    movq %rdi, %rax
    movq %rsi, %rdi
    movq %rdx, %rsi
    movq %rcx, %rdx

    syscall
    ret

.size __q_syscall3, .-__q_syscall3
