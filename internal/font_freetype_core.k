namespace font_freetype_core;

inline fn scale_em(units: i64, ppem: i64) -> i64 {
    return (units * ppem + 512) >> 10;
}
