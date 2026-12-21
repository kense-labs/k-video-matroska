namespace video_matroska_core;

import std;

inline fn valid_ebml_magic(b: const u8[:]) -> bool {
    return b.len >= 4 && b[0] == 26 && b[1] == 69 && b[2] == 223 && b[3] == 163;
}
