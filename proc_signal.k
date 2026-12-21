namespace proc_signal;

import std;
import os;

struct Child { id: i64, done: bool = false, code: i64 = 0, signal: i64 = 0 }
inline fn signal_diagnostic(c: Child&) -> const u8[:] { if c.done { return "already reaped"; } if c.id <= 0 { return "invalid handle"; } return ""; }
inline fn finish(c: Child&, code: i64) -> bool {
    if c.done || code < 0 || code > 255 { return false; }
    c.code = code; c.signal = if code > 128 && code <= 159 { code - 128 } else { -1 }; c.done = true; return true;
}
inline fn wait_signal(c: Child&, ms: i32) -> bool {
    if signal_diagnostic(c).len != 0 || ms < 0 { return false; }
    let f = proc_poll(c.id, ms);
    if f < 0 || (f & 4) == 0 { return false; }
    let code = proc_wait(c.id); proc_close(c.id); c.id = 0;
    return finish(c, code);
}
