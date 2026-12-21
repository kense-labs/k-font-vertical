namespace font_vertical;

import std;
import .internal.font_vertical_core;

struct VerticalLayout {
    ok:          bool = false,
    rc:          i64  = 0,
    columns:     i64  = 0,
    total_w:     i64  = 0,
    first_col_x: i64  = 0,
}

inline fn vertical_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vertical_metrics"; }
    if rc == 2 { return "container_shorter_than_glyph"; }
    return "unknown_error";
}

inline fn place_vertical(glyph_count: i64, glyph_h: i64, col_w: i64, max_h: i64) -> VerticalLayout {
    if glyph_count <= 0 || glyph_h <= 0 || col_w <= 0 || max_h <= 0 {
        return VerticalLayout { ok: false, rc: 1, .. };
    }
    let per_col = max_h / glyph_h;
    if per_col <= 0 {
        return VerticalLayout { ok: false, rc: 2, .. };
    }
    let cols = font_vertical_core::ceil_div(glyph_count, per_col);
    let last_col_x = (cols - 1) * col_w;
    return VerticalLayout { ok: true, rc: 0, columns: cols, total_w: cols * col_w, first_col_x: last_col_x };
}
