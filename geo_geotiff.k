namespace geo_geotiff;

import std;
import .internal.geo_geotiff_core;

struct GeoGrid {
    ok:            bool = false,
    rc:            i64  = 0,
    little_endian: bool = true,
    width:         i64  = 0,
    height:        i64  = 0,
    bands:         i64  = 0,
    cell_count:    i64  = 0,
}

inline fn geotiff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_tiff_header"; }
    if rc == 2 { return "invalid_tiff_byte_order"; }
    if rc == 3 { return "invalid_tiff_magic"; }
    return "invalid_grid_dimensions";
}

inline fn read_grid(hdr: const u8[:]) -> GeoGrid {
    // 14-byte compact GeoTIFF header: [0..2]=II/MM, [2..4]=42, [4..8]=width, [8..12]=height, [12..14]=bands
    if hdr.len < 14 {
        return GeoGrid { ok: false, rc: 1, .. };
    }
    var le = true;
    if hdr[0] == 73 && hdr[1] == 73 {
        le = true;
    } else if hdr[0] == 77 && hdr[1] == 77 {
        le = false;
    } else {
        return GeoGrid { ok: false, rc: 2, .. };
    }
    let magic = geo_geotiff_core::u16_at(hdr, 2, le);
    if magic != 42 {
        return GeoGrid { ok: false, rc: 3, .. };
    }
    let w = geo_geotiff_core::u32_at(hdr, 4, le);
    let h = geo_geotiff_core::u32_at(hdr, 8, le);
    let b = geo_geotiff_core::u16_at(hdr, 12, le);
    if w <= 0 || h <= 0 || w > 65536 || h > 65536 || b <= 0 || b > 16 {
        return GeoGrid { ok: false, rc: 4, .. };
    }
    return GeoGrid { ok: true, rc: 0, little_endian: le, width: w, height: h, bands: b, cell_count: w * h };
}
