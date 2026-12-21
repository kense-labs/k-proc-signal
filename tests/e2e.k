import std;
import proc_signal from "..";
import os;

fn main() {
    var argv = str(""); for arg in ["k", "run", "tests/child.k"] { argv.append(arg); argv.push(0); } argv.push(0);

    let id = proc_spawn_ex(argv, "", "", true, "", false, false);
    var c = proc_signal::Child { id, .. };
    assert(id > 0 && !proc_signal::wait_signal(c, 0));
    assert(!proc_signal::is_signaled(c) && !proc_signal::is_exited(c));
    assert(proc_signal::terminate(c));
    for j in 200 { if proc_signal::wait_signal(c, 20) { break; } }
    assert(c.done && c.signal == 15 && proc_signal::is_signaled(c) && !proc_signal::is_exited(c));
    assert(proc_signal::signal_name(c.signal) == "SIGTERM");
    assert(proc_signal::signal_name(9) == "SIGKILL");
    assert(proc_signal::signal_name(99) == "");
    assert(!proc_signal::wait_signal(c, 0));
    assert(!proc_signal::kill(c));

    var c2 = proc_signal::Child { 1, .. };
    assert(proc_signal::finish(c2, 0));
    assert(proc_signal::is_exited(c2) && !proc_signal::is_signaled(c2));
    print("E2E OK");
}
