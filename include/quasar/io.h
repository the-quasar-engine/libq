#ifndef q_io_h
#define q_io_h

#include "types.h"

/**
 * Write up to count bytes from buf to an open file descriptor.
 *
 * @param fd    Destination file descriptor.
 * @param buf   Pointer to the bytes to write. It must be valid for count bytes
 *              when count is greater than zero.
 * @param count Maximum number of bytes to attempt to write.
 *
 * @return The number of bytes written on success, or a negative system-call
 *         error value on failure.
 */
ssize_t write(int fd, const void *buf, size_t count);

/**
 * Read up to count bytes from an open file descriptor into buf.
 *
 * @param fd    Source file descriptor.
 * @param buf   Pointer to the buffer where the read bytes will be stored. It
 *              must be valid for count bytes when count is greater than zero.
 * @param count Maximum number of bytes to attempt to read.
 *
 * @return The number of bytes read on success, or a negative system-call
 *         error value on failure.
 */
ssize_t read(int fd, void *buf, size_t count);

#endif