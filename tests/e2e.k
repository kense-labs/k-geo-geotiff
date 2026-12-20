import std;
import geo_geotiff from "..";

fn main() {
    let le: const u8[14] = [73, 73, 42, 0, 16, 0, 0, 0, 8, 0, 0, 0, 3, 0];
    let g = geo_geotiff::read_grid(le[..]);
    assert(g.ok && g.little_endian && g.width == 16 && g.height == 8 && g.bands == 3 && g.cell_count == 128);

    let bad: const u8[14] = [73, 73, 43, 0, 16, 0, 0, 0, 8, 0, 0, 0, 3, 0];
    let r = geo_geotiff::read_grid(bad[..]);
    assert(!r.ok && r.rc == 3);
    assert(geo_geotiff::geotiff_diagnostic(r.rc) == "invalid_tiff_magic");

    let be: const u8[14] = [77, 77, 0, 42, 0, 0, 0, 4, 0, 0, 0, 5, 0, 1];
    let g2 = geo_geotiff::read_grid(be[..]);
    assert(g2.ok && !g2.little_endian && g2.cell_count == 20);

    let short_h: const u8[4] = [73, 73, 42, 0];
    let b1 = geo_geotiff::read_grid(short_h[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_dim: const u8[14] = [73, 73, 42, 0, 0, 0, 0, 0, 8, 0, 0, 0, 3, 0];
    let b4 = geo_geotiff::read_grid(bad_dim[..]);
    assert(!b4.ok && b4.rc == 4);
    assert(geo_geotiff::geotiff_diagnostic(0) == "ok");
    assert(geo_geotiff::geotiff_diagnostic(1) == "truncated_tiff_header");
    assert(geo_geotiff::geotiff_diagnostic(4) == "invalid_grid_dimensions");
    print("E2E OK");
}
