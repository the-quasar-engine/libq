#ifndef q_types_h
#define q_types_h

/** Unsigned integer type used for object and memory sizes. */
typedef __SIZE_TYPE__    size_t;
/** Signed integer type used to represent differences between pointers. */
typedef __PTRDIFF_TYPE__ ptrdiff_t;
/** Signed integer type used to return byte counts or errors. */
typedef long int         ssize_t;
/** Unsigned 64-bit integer type. */
typedef unsigned long long uint64_t;
/** Unsigned 32-bit integer type. */
typedef unsigned int       uint32_t;
/** Unsigned 16-bit integer type. */
typedef unsigned short     uint16_t;
/** Unsigned 8-bit integer type. */
typedef unsigned char      uint8_t;

#endif