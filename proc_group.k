namespace proc_group;

import std;
import os;

struct Group { ids: i64[32] = [0; 32], n: i64 = 0, closed: bool = false }
fn group_diagnostic(g: Group&, id: i64) -> const u8[:] {
    if g.closed || g.n >= 32 || id <= 0 { return "unavailable"; }
    for i in g.n { if g.ids[i] == id { return "duplicate"; } } return "";
}
fn add(g: Group&, id: i64) -> bool {
    if group_diagnostic(g, id).len != 0 { return false; }
    g.ids[g.n] = id; g.n += 1; return true;
}
fn signal_group(g: Group&, sig: i32) -> i64 {
    if g.closed || sig < 1 || sig > 31 { return -1; }
    var n = 0; for i in g.n { if proc_kill(g.ids[i], sig) { n += 1; } } return n;
}
fn reap(g: Group&) -> i64 {
    if g.closed { return -1; } g.closed = true; let n = g.n;
    for i in n { proc_wait(g.ids[i]); proc_close(g.ids[i]); g.ids[i] = 0; }
    g.n = 0; return n;
}
