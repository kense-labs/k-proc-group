import std;
import proc_group from "..";
import os;

fn main() {
    var argv = str(""); for arg in ["k", "run", "tests/child.k"] { argv.append(arg); argv.push(0); } argv.push(0);

    var g = proc_group::Group { .. };
    for i in 2 { let id = proc_spawn_ex(argv, "", "", true, "", false, false); assert(proc_group::add(g, id) && !proc_group::add(g, id)); }
    assert(proc_group::signal_group(g, 0) == -1 && proc_group::signal_group(g, 15) == 2);
    assert(proc_group::reap(g) == 2 && proc_group::reap(g) == -1 && proc_group::signal_group(g, 15) == -1);
    print("E2E OK");
}
