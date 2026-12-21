namespace education_slides;

import std;
import .internal.education_slides_core;

struct SlideDeck {
    ok:              bool = false,
    rc:              i64  = 0,
    slide_count:     i64  = 0,
    max_slide_lines: i64  = 0,
}

inline fn slides_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_deck_or_invalid_limit"; }
    return "slide_exceeds_max_lines_budget";
}

inline fn make_slides(md: const u8[:], max_lines_per_slide: i64) -> SlideDeck {
    if md.len == 0 || max_lines_per_slide <= 0 {
        return SlideDeck { ok: false, rc: 1, .. };
    }
    var slides:         i64 = 1;
    var cur_lines:      i64 = 0;
    var max_lines_seen: i64 = 0;
    var pos:            i64 = 0;
    while pos < md.len {
        var eol = pos;
        while eol >= 0 && eol < md.len && md[eol] != 10 { eol += 1; }
        if education_slides_core::is_divider(md, pos, eol) {
            if cur_lines > max_lines_seen { max_lines_seen = cur_lines; }
            slides += 1;
            cur_lines = 0;
        } else {
            cur_lines += 1;
        }
        pos = if eol < md.len { eol + 1 } else { eol };
    }
    if cur_lines > max_lines_seen { max_lines_seen = cur_lines; }
    if max_lines_seen > max_lines_per_slide {
        return SlideDeck { ok: false, rc: 2, slide_count: slides, max_slide_lines: max_lines_seen };
    }
    return SlideDeck { ok: true, rc: 0, slide_count: slides, max_slide_lines: max_lines_seen };
}
