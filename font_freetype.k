namespace font_freetype;

import std;
import .internal.font_freetype_core;

struct RasterBitmap {
    ok:     bool = false,
    rc:     i64  = 0,
    width:  i64  = 0,
    height: i64  = 0,
    stride: i64  = 0,
    bytes:  i64  = 0,
}

inline fn freetype_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_glyph_or_ppem"; }
    return "unknown_error";
}

inline fn rasterize_glyph(glyph_id: i64, ppem: i64, subpixel: bool) -> RasterBitmap {
    if glyph_id < 0 || ppem < 6 || ppem > 256 {
        return RasterBitmap { ok: false, rc: 1, .. };
    }
    if glyph_id == 0 {
        return RasterBitmap { ok: true, rc: 0, width: 0, height: 0, stride: 0, bytes: 0 };
    }
    let w = font_freetype_core::scale_em(600, ppem);
    let h = font_freetype_core::scale_em(800, ppem);
    let rw = if w < 1 { 1 } else { w };
    let rh = if h < 1 { 1 } else { h };
    let stride = if subpixel { rw * 3 } else { rw };
    return RasterBitmap { ok: true, rc: 0, width: rw, height: rh, stride: stride, bytes: stride * rh };
}
