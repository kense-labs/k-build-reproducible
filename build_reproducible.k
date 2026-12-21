namespace build_reproducible;

import std;
import .internal.build_reproducible_core;

struct ReproReport {
    ok:           bool = false,
    rc:           i64  = 0,
    reproducible: bool = false,
}

inline fn reproducible_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_artifact_metadata"; }
    if rc == 2 { return "artifact_size_drift"; }
    if rc == 3 { return "artifact_digest_drift"; }
    return "unknown_error";
}

inline fn compare_outputs(size_a: i64, digest_a: i64, size_b: i64, digest_b: i64) -> ReproReport {
    if !build_reproducible_core::valid_artifact(size_a, digest_a) || !build_reproducible_core::valid_artifact(size_b, digest_b) {
        return ReproReport { ok: false, rc: 1, reproducible: false };
    }
    if size_a != size_b {
        return ReproReport { ok: false, rc: 2, reproducible: false };
    }
    if digest_a != digest_b {
        return ReproReport { ok: false, rc: 3, reproducible: false };
    }
    return ReproReport { ok: true, rc: 0, reproducible: true };
}
