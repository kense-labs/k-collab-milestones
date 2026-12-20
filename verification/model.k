import std;
import collab_milestones from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers:  const i64[2] = [1, 2];
    let dones: const i64[4] = [-1, 0, 5, 12];
    let tots:  const i64[2] = [0, 10];
    for vi in 0..2 {
        for di in 0..4 {
            for ti in 0..2 {
                var m = collab_milestones::Milestone { version: 2, done: 1, total: 10 };
                let exp = vers[vi] == 2 && tots[ti] > 0 && dones[di] >= 0 && dones[di] <= tots[ti];
                let r = collab_milestones::update_milestone(m, dones[di], tots[ti], vers[vi]);
                let post = if exp {
                    r.rc == 0 && r.progress_pct == (dones[di] * 100) / tots[ti] && m.version == 3
                } else {
                    r.rc > 0 && m.done == 1 && m.version == 2
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
