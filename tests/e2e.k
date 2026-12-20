import std;
import publish_bib from "..";

fn main() {
    let b = "@article{k2026, author={Lin}, title={Pure K}}";
    let r = publish_bib::parse_reference(b);
    assert(r.ok && r.entry_kind == 1);

    let bad = publish_bib::parse_reference("@article{k2026, author={Lin}}");
    assert(!bad.ok && bad.rc == 3);
    assert(publish_bib::bib_diagnostic(bad.rc) == "missing_required_author_or_title");
    print("E2E OK");
}
