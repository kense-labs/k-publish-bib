import std;
import publish_bib from "..";

fn main() {
    let b = "@article{k2026, author={Lin}, title={Pure K}}";
    let r = publish_bib::parse_reference(b);
    assert(r.ok && r.entry_kind == 1);

    let bad = publish_bib::parse_reference("@article{k2026, author={Lin}}");
    assert(!bad.ok && bad.rc == 3);
    assert(publish_bib::bib_diagnostic(bad.rc) == "missing_required_author_or_title");

    let r2 = publish_bib::parse_reference("@book{b1, author={A}, title={T}}");
    assert(r2.ok && r2.entry_kind == 2);
    let r3 = publish_bib::parse_reference("@inproceedings{c1, author={A}, title={T}}");
    assert(r3.ok && r3.entry_kind == 3);
    let e1 = publish_bib::parse_reference("@misc{m1, author={A}, title={T}}");
    assert(!e1.ok && e1.rc == 1);
    let e2 = publish_bib::parse_reference("@article{unbal, author={A}");
    assert(!e2.ok && e2.rc == 2);
    let e3 = publish_bib::parse_reference("@article{k1, title={T}}");
    assert(!e3.ok && e3.rc == 3);
    assert(publish_bib::bib_diagnostic(0) == "ok");
    assert(publish_bib::bib_diagnostic(1) == "unsupported_bibtex_entry_type");
    assert(publish_bib::bib_diagnostic(2) == "unbalanced_bibtex_braces");
    print("E2E OK");
}
