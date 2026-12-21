import std;
import proc_group from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 {
        var g = proc_group::Group { .. };
        var code = i;
        var seen: bool[4] = [false; 4];
        var n = 0;
        for j in 3 {
            let x = code % 4; code /= 4;
            let expected = x > 1 && !seen[x];
            seen[x] = true;
            let ok = proc_group::add(g, x - 1);
            if expected { n += 1; }
            let post = proc_group::count(g) == n && (!ok || (g.ids[g.n - 1] == x - 1 && proc_group::contains(g, x - 1)));
            law(i * 3 + j, expected, ok, post);
        }
    }
}
