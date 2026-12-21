namespace source_cst;

import std;
import .internal.source_cst_core;

struct CstEdit {
    ok:    bool      = false,
    rc:    i64       = 0,
    delta: i64       = 0,
    text:  u8[..127] = "",
}

inline fn cst_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_byte_range"; }
    if rc == 2 { return "edited_buffer_overflow"; }
    return "unknown_error";
}

inline fn replace_range(src: const u8[:], start: i64, end: i64, rep: const u8[:]) -> CstEdit {
    if start < 0 || end < start || end > src.len {
        return CstEdit { ok: false, rc: 1, .. };
    }
    let new_len = src.len - (end - start) + rep.len;
    if new_len > 127 {
        return CstEdit { ok: false, rc: 2, .. };
    }
    var buf: u8[>..] = [];
    source_cst_core::splice_bytes(src, start, end, rep, buf);
    var out = CstEdit { ok: true, rc: 0, delta: rep.len - (end - start), .. };
    out.text = buf[..];
    return out;
}
