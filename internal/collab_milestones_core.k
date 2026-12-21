namespace collab_milestones_core;

import std;

inline fn valid_counts(done: i64, total: i64) -> bool {
    return total > 0 && done >= 0 && done <= total;
}
