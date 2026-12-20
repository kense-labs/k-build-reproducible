import std;
import build_reproducible from "..";

fn main() {
    let ok = build_reproducible::compare_outputs(4096, 12345, 4096, 12345);
    assert(ok.ok && ok.reproducible);

    let drift = build_reproducible::compare_outputs(4096, 12345, 4096, 99999);
    assert(!drift.ok && drift.rc == 3 && !drift.reproducible);
    assert(build_reproducible::reproducible_diagnostic(drift.rc) == "artifact_digest_drift");
    print("E2E OK");
}
