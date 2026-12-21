namespace geo_geotiff_core;

import std;

inline fn u16_at(buf: const u8[:], off: i64, le: bool) -> i64 {
    let a = buf[off] as i64;
    let b = buf[off + 1] as i64;
    return if le { a + b * 256 } else { b + a * 256 };
}

inline fn u32_at(buf: const u8[:], off: i64, le: bool) -> i64 {
    let b0 = buf[off] as i64;
    let b1 = buf[off + 1] as i64;
    let b2 = buf[off + 2] as i64;
    let b3 = buf[off + 3] as i64;
    if le { return b0 + b1 * 256 + b2 * 65536 + b3 * 16777216; }
    return b3 + b2 * 256 + b1 * 65536 + b0 * 16777216;
}
