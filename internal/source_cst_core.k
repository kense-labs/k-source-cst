namespace source_cst_core;

import std;

inline fn splice_bytes(src: const u8[:], start: i64, end: i64, rep: const u8[:], out: u8[>..]&) {
    out.clear();
    out.append(src[0..start]);
    out.append(rep);
    out.append(src[end..src.len]);
}
