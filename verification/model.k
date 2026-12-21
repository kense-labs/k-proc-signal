import std;
import proc_signal from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 258 {
        var c = proc_signal::Child { 1, .. };
        let x = i - 1;
        let ok = proc_signal::finish(c, x);
        let want = if x >= 129 && x < 160 { x - 128 } else { -1 };
        let sig_ok = if want > 0 { proc_signal::is_signaled(c) && !proc_signal::is_exited(c) } else { !proc_signal::is_signaled(c) && proc_signal::is_exited(c) };
        let name_ok = if want == 15 { proc_signal::signal_name(want) == "SIGTERM" } else if want == 9 { proc_signal::signal_name(want) == "SIGKILL" } else { true };
        law(i, i > 0 && i < 257, ok, if ok { !proc_signal::finish(c, 0) && c.code == x && c.signal == want && sig_ok && name_ok } else { !c.done && c.code == 0 && !proc_signal::is_signaled(c) && !proc_signal::is_exited(c) });
    }
}
