#ifndef q_proc_h
#define q_proc_h

/**
 * Terminate the calling process with an exit status.
 *
 * This function never returns. The low-order eight bits of status are
 * typically used as the process exit status.
 *
 * @param status Exit status to report to the parent process.
 */
_Noreturn void exit(int status);

#endif