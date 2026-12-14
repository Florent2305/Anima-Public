#pragma once

/**
 * @file animaOSAL.h
 * @brief Lightweight Operating System Abstraction Layer (OSAL) providing
 *        portable macros/helpers that dispatch to secure CRT functions on
 *        MSVC (_s variants) and standard C/POSIX equivalents on Unix/macOS.
 */

#include <cstddef>
#include <cstdio>
#include <cstring>

namespace anima
{
namespace osal
{

inline FILE *fopen_secure(const char *filename, const char *mode)
{
#ifdef _MSC_VER
    FILE *fp = nullptr;
    return (::fopen_s(&fp, filename, mode) == 0) ? fp : nullptr;
#else
    return std::fopen(filename, mode);
#endif
}

inline void strcpy_secure(char *dst, std::size_t dstSize, const char *src)
{
    if (!dst || dstSize == 0)
        return;

    const char *safeSrc = src ? src : "";
#ifdef _MSC_VER
    ::strncpy_s(dst, dstSize, safeSrc, _TRUNCATE);
#else
    std::strncpy(dst, safeSrc, dstSize - 1);
    dst[dstSize - 1] = '\0';
#endif
}

template <typename... Args>
inline int snprintf_secure(char *buf, std::size_t bufSize, const char *fmt, Args... args)
{
#ifdef _MSC_VER
    return ::_snprintf_s(buf, bufSize, _TRUNCATE, fmt, args...);
#else
    return std::snprintf(buf, bufSize, fmt, args...);
#endif
}

template <typename... Args>
inline int printf_secure(const char *fmt, Args... args)
{
#ifdef _MSC_VER
    return ::printf_s(fmt, args...);
#else
    return std::printf(fmt, args...);
#endif
}

template <typename... Args>
inline int fprintf_secure(FILE *stream, const char *fmt, Args... args)
{
#ifdef _MSC_VER
    return ::fprintf_s(stream, fmt, args...);
#else
    return std::fprintf(stream, fmt, args...);
#endif
}

template <typename... Args>
inline int sscanf_secure(const char *str, const char *fmt, Args... args)
{
#ifdef _MSC_VER
    return ::sscanf_s(str, fmt, args...);
#else
    return std::sscanf(str, fmt, args...);
#endif
}

inline int sscanf_string_secure(const char *str, const char *fmt, char *buf, std::size_t bufSize)
{
    if (!buf || bufSize == 0)
        return 0;
#ifdef _MSC_VER
    return ::sscanf_s(str, fmt, buf, static_cast<unsigned int>(bufSize));
#else
    return std::sscanf(str, fmt, buf);
#endif
}

} // end namespace osal
} // end namespace anima

#define ANIMA_FOPEN(filename, mode) \
    ::anima::osal::fopen_secure((filename), (mode))

#define ANIMA_STRCPY(dst, dstSize, src) \
    ::anima::osal::strcpy_secure((dst), (dstSize), (src))

#define ANIMA_SNPRINTF(buf, bufSize, fmt, ...) \
    ::anima::osal::snprintf_secure((buf), (bufSize), (fmt), __VA_ARGS__)

#define ANIMA_PRINTF(...) \
    ::anima::osal::printf_secure(__VA_ARGS__)

#define ANIMA_FPRINTF(stream, ...) \
    ::anima::osal::fprintf_secure((stream), __VA_ARGS__)

#define ANIMA_SSCANF(str, fmt, ...) \
    ::anima::osal::sscanf_secure((str), (fmt), __VA_ARGS__)

#define ANIMA_SSCANF_STR(str, fmt, buf, bufSize) \
    ::anima::osal::sscanf_string_secure((str), (fmt), (buf), (bufSize))
