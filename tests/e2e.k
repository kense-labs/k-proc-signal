import std;
import proc_signal from "..";
import os;

fn main() {
    var argv = str(""); for arg in ["k", "run", "tests/child.k"] { argv.append(arg); argv.push(0); } argv.push(0);

    let id = proc_spawn_ex(argv, "", "", true, "", false, false);
    var c = proc_signal::Child { id, .. }; assert(id > 0 && !proc_signal::wait_signal(c, 0));
    assert(proc_kill(id, 15));
    for j in 200 { if proc_signal::wait_signal(c, 20) { break; } }
    assert(c.done && c.signal == 15 && !proc_signal::wait_signal(c, 0));
    print("E2E OK");
}
