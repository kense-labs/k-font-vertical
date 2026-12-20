import std;
import font_vertical from "..";

fn main() {
    let r = font_vertical::place_vertical(10, 16, 20, 64);
    assert(r.ok && r.columns == 3 && r.total_w == 60 && r.first_col_x == 40);

    let short = font_vertical::place_vertical(5, 20, 20, 12);
    assert(!short.ok && short.rc == 2);
    assert(font_vertical::vertical_diagnostic(short.rc) == "container_shorter_than_glyph");

    let single = font_vertical::place_vertical(3, 16, 20, 64);
    assert(single.ok && single.columns == 1 && single.first_col_x == 0);
    assert(font_vertical::vertical_diagnostic(0) == "ok");
    assert(font_vertical::vertical_diagnostic(1) == "invalid_vertical_metrics");
    assert(font_vertical::vertical_diagnostic(2) == "container_shorter_than_glyph");
    assert(font_vertical::vertical_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_vertical::place_vertical(0, 16, 20, 64);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
