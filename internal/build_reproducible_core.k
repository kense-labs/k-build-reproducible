namespace build_reproducible_core;

import std;

inline fn valid_artifact(size: i64, digest: i64) -> bool {
    return size > 0 && digest > 0;
}
