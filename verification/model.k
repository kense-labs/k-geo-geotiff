import std;
import geo_geotiff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ords:   const u8[3] = [73, 77, 65];
    let magics: const u8[2] = [42, 43];
    let widths: const u8[3] = [0, 4, 10];
    for oi in 0..3 {
        for mi in 0..2 {
            for wi in 0..3 {
                var buf: u8[14] = [0; 14];
                buf[0] = ords[oi]; buf[1] = ords[oi];
                if ords[oi] == 77 {
                    buf[3] = magics[mi]; buf[7] = widths[wi]; buf[11] = 2; buf[13] = 1;
                } else {
                    buf[2] = magics[mi]; buf[4] = widths[wi]; buf[8] = 2; buf[12] = 1;
                }
                let exp = (ords[oi] == 73 || ords[oi] == 77) && magics[mi] == 42 && widths[wi] > 0;
                let g = geo_geotiff::read_grid(buf[..]);
                let post = if exp { g.rc == 0 && g.cell_count == (widths[wi] as i64) * 2 } else { g.rc > 0 };
                law(idx, exp, g.ok, post);
                idx += 1;
            }
        }
    }
}
