import std;
import source_cst from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let src = "abcd";
    for st in 0..5 {
        for en in 0..6 {
            let exp = st <= en && en <= 4;
            let r = source_cst::replace_range(src, st, en, "XY");
            let post = if exp {
                r.rc == 0 && r.delta == 2 - (en - st) && r.text.len == 4 + r.delta
            } else {
                r.rc == 1 && r.text.len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
