import std;
import font_freetype from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for g_i in 0..3 {
        for p_i in 0..4 {
            for sub in 0..2 {
                let g = if g_i == 0 { -1 } else if g_i == 1 { 0 } else { 65 };
                let ppem = if p_i == 0 { 4 } else if p_i == 1 { 12 } else if p_i == 2 { 24 } else { 300 };
                let exp = g >= 0 && ppem >= 6 && ppem <= 256;
                let r = font_freetype::rasterize_glyph(g, ppem, sub == 1);
                let post = if exp {
                    if g == 0 {
                        r.bytes == 0 && r.width == 0
                    } else {
                        r.width >= 1 && r.height >= 1 && r.stride == (if sub == 1 { r.width * 3 } else { r.width }) && r.bytes == r.stride * r.height
                    }
                } else {
                    r.rc == 1 && r.bytes == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
