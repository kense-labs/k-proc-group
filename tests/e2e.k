import std;
import proc_group from "..";
import os;

fn main() {
    var argv = str(""); for arg in ["k", "run", "tests/child.k"] { argv.append(arg); argv.push(0); } argv.push(0);

    var g = proc_group::Group { .. };
    assert(proc_group::count(g) == 0 && !proc_group::is_closed(g));
    var first_id: i64 = 0;
    for i in 2 {
        let id = proc_spawn_ex(argv, "", "", true, "", false, false);
        if i == 0 { first_id = id; }
        assert(proc_group::add(g, id) && !proc_group::add(g, id) && proc_group::contains(g, id));
    }
    assert(proc_group::count(g) == 2);
    assert(proc_group::remove(g, first_id) && !proc_group::contains(g, first_id) && proc_group::count(g) == 1);
    assert(proc_group::add(g, first_id) && proc_group::count(g) == 2);
    assert(proc_group::signal_group(g, 0) == -1 && proc_group::terminate_group(g) == 2);
    assert(proc_group::reap(g) == 2 && proc_group::is_closed(g) && proc_group::reap(g) == -1 && proc_group::kill_group(g) == -1);
    print("E2E OK");
}
