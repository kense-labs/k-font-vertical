import std;
import font_vertical from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for gc_i in 0..3 {
        for mh_i in 0..4 {
            for cw_i in 0..2 {
                let gc = if gc_i == 0 { 0 } else if gc_i == 1 { 3 } else { 10 };
                let mh = if mh_i == 0 { 0 } else if mh_i == 1 { 10 } else if mh_i == 2 { 32 } else { 64 };
                let cw = if cw_i == 0 { 0 } else { 20 };
                let per = mh / 16;
                let exp = gc > 0 && cw > 0 && mh > 0 && per > 0;
                let r = font_vertical::place_vertical(gc, 16, cw, mh);
                let ec = if exp { (gc + per - 1) / per } else { 0 };
                let post = if exp {
                    r.rc == 0 && r.columns == ec && r.total_w == ec * cw && r.first_col_x == (ec - 1) * cw
                } else {
                    r.rc > 0 && r.columns == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
