import std;
import proc_signal from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 258 { var c = proc_signal::Child { 1, .. }; let x = i - 1; let ok = proc_signal::finish(c, x);
        let want = if x >= 129 && x < 160 { x - 128 } else { -1 };
        law(i, i > 0 && i < 257, ok, if ok { !proc_signal::finish(c, 0) && c.code == x && c.signal == want } else { !c.done && c.code == 0 }); }
}
