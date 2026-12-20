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
    print("E2E OK");
}
