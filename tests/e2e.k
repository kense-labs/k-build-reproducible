import std;
import build_reproducible from "..";

fn main() {
    let ok = build_reproducible::compare_outputs(4096, 12345, 4096, 12345);
    assert(ok.ok && ok.reproducible);

    let drift = build_reproducible::compare_outputs(4096, 12345, 4096, 99999);
    assert(!drift.ok && drift.rc == 3 && !drift.reproducible);
    assert(build_reproducible::reproducible_diagnostic(drift.rc) == "artifact_digest_drift");
    assert(build_reproducible::reproducible_diagnostic(99) == "unknown_error");
    let e1 = build_reproducible::compare_outputs(-1, 12345, 4096, 12345);
    assert(!e1.ok && e1.rc == 1);
    let e2 = build_reproducible::compare_outputs(4096, 12345, 4097, 12345);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
