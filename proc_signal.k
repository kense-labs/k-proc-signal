namespace proc_signal;

import std;
import os;

struct Child { id: i64, done: bool = false, code: i64 = 0, signal: i64 = 0 }

inline fn signal_diagnostic(c: Child&) -> const u8[:] {
    if c.done { return "already reaped"; }
    if c.id <= 0 { return "invalid handle"; }
    return "";
}

inline fn finish(c: Child&, code: i64) -> bool {
    if c.done || code < 0 || code > 255 { return false; }
    c.code = code;
    c.signal = if code > 128 && code <= 159 { code - 128 } else { -1 };
    c.done = true;
    return true;
}

inline fn is_signaled(c: Child&) -> bool {
    return c.done && c.signal > 0;
}

inline fn is_exited(c: Child&) -> bool {
    return c.done && c.signal < 0;
}

inline fn signal_name(sig: i64) -> const u8[:] {
    if sig == 1 { return "SIGHUP"; }
    if sig == 2 { return "SIGINT"; }
    if sig == 3 { return "SIGQUIT"; }
    if sig == 4 { return "SIGILL"; }
    if sig == 5 { return "SIGTRAP"; }
    if sig == 6 { return "SIGABRT"; }
    if sig == 9 { return "SIGKILL"; }
    if sig == 11 { return "SIGSEGV"; }
    if sig == 13 { return "SIGPIPE"; }
    if sig == 14 { return "SIGALRM"; }
    if sig == 15 { return "SIGTERM"; }
    if sig == 10 { return "SIGUSR1"; }
    if sig == 12 { return "SIGUSR2"; }
    if sig == 17 { return "SIGCHLD"; }
    if sig == 18 { return "SIGCONT"; }
    if sig == 19 { return "SIGSTOP"; }
    if sig == 20 { return "SIGTSTP"; }
    return "";
}

inline fn send_signal(c: Child&, sig: i32) -> bool {
    if c.done || c.id <= 0 || sig <= 0 || sig > 31 { return false; }
    return proc_kill(c.id, sig);
}

inline fn terminate(c: Child&) -> bool {
    return send_signal(c, 15);
}

inline fn kill(c: Child&) -> bool {
    return send_signal(c, 9);
}

inline fn wait_signal(c: Child&, ms: i32) -> bool {
    if signal_diagnostic(c).len != 0 || ms < 0 { return false; }
    let f = proc_poll(c.id, ms);
    if f < 0 || (f & 4) == 0 { return false; }
    let code = proc_wait(c.id); proc_close(c.id); c.id = 0;
    return finish(c, code);
}
