namespace collab_milestones;

import std;
import .internal.collab_milestones_core;

struct Milestone {
    version: i64 = 1,
    done:    i64 = 0,
    total:   i64 = 10,
}

struct MilestoneUpdate {
    ok:           bool = false,
    rc:           i64  = 0,
    progress_pct: i64  = 0,
    version:      i64  = 0,
}

inline fn milestones_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stale_milestone_version"; }
    return "invalid_milestone_item_counts";
}

inline fn update_milestone(m: Milestone&, done: i64, total: i64, base_ver: i64) -> MilestoneUpdate {
    if base_ver != m.version {
        return MilestoneUpdate { ok: false, rc: 1, progress_pct: (m.done * 100) / m.total, version: m.version };
    }
    if !collab_milestones_core::valid_counts(done, total) {
        return MilestoneUpdate { ok: false, rc: 2, progress_pct: (m.done * 100) / m.total, version: m.version };
    }
    m.done = done;
    m.total = total;
    m.version += 1;
    let pct = (done * 100) / total;
    return MilestoneUpdate { ok: true, rc: 0, progress_pct: pct, version: m.version };
}
