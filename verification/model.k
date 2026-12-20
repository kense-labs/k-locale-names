import std;
import locale_names from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for loc in 0..4 {
        for g_i in 0..3 {
            for f_i in 0..2 {
                let gv: const u8[:] = if g_i == 0 { "" } else if g_i == 1 { "A" } else { "Roy" };
                let fm: const u8[:] = if f_i == 0 { "" } else { "Lin" };
                let exp = loc <= 2 && gv.len > 0 && fm.len > 0;
                let r = locale_names::order_name(loc, gv, fm);
                let sf = loc == 1 || loc == 2;
                let elen = gv.len + fm.len + (if sf { 0 } else { 1 });
                let post = if exp {
                    r.rc == 0 && r.surname_first == sf && r.full_name.len == elen && r.full_name[0] == (if sf { fm[0] } else { gv[0] })
                } else {
                    r.rc == 1 && r.full_name.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
