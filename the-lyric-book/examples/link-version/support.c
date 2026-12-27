#include "lyric_native.h"

uint32_t major_version(uint32_t v) {
    // Discard the minor version, not the whole low word.
    return v >> 8;
}
