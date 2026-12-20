import std;
import collab_milestones from "..";

fn main() {
    var m = collab_milestones::Milestone { version: 1, done: 0, total: 10 };
    let r = collab_milestones::update_milestone(m, 5, 10, 1);
    assert(r.ok && r.progress_pct == 50 && r.version == 2);

    let bad = collab_milestones::update_milestone(m, 12, 10, 2);
    assert(!bad.ok && bad.rc == 2 && m.done == 5);
    assert(collab_milestones::milestones_diagnostic(bad.rc) == "invalid_milestone_item_counts");
    print("E2E OK");
}
