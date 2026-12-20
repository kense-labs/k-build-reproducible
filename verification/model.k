import std;
import build_reproducible from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sa in 0..3 {
        for sb in 1..3 {
            for da in 1..3 {
                for db in 1..3 {
                    let exp = sa > 0 && sa == sb && da == db;
                    let r = build_reproducible::compare_outputs(sa * 10, da * 7, sb * 10, db * 7);
                    let post = if exp { r.rc == 0 && r.reproducible } else { r.rc > 0 && !r.reproducible };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
