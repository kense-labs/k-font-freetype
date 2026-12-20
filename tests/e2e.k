import std;
import font_freetype from "..";

fn main() {
    let r = font_freetype::rasterize_glyph(65, 16, true);
    assert(r.ok && r.width > 0 && r.stride == r.width * 3 && r.bytes == r.stride * r.height);

    let bad = font_freetype::rasterize_glyph(65, 2, false);
    assert(!bad.ok && bad.rc == 1);
    assert(font_freetype::freetype_diagnostic(bad.rc) == "invalid_glyph_or_ppem");

    let sp = font_freetype::rasterize_glyph(0, 16, false);
    assert(sp.ok && sp.bytes == 0);
    assert(font_freetype::freetype_diagnostic(0) == "ok");
    assert(font_freetype::freetype_diagnostic(1) == "invalid_glyph_or_ppem");
    assert(font_freetype::freetype_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
