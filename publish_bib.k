namespace publish_bib;

import std;
import .internal.publish_bib_core;

struct BibEntry {
    ok:         bool = false,
    rc:         i64  = 0,
    entry_kind: i64  = 0, // 1=article, 2=book, 3=inproceedings
}

inline fn bib_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_bibtex_entry_type"; }
    if rc == 2 { return "unbalanced_bibtex_braces"; }
    return "missing_required_author_or_title";
}

inline fn parse_reference(entry: const u8[:]) -> BibEntry {
    var kind: i64 = 0;
    if publish_bib_core::find_bib(entry, 0, "@article{") == 0 { kind = 1; }
    else if publish_bib_core::find_bib(entry, 0, "@book{") == 0 { kind = 2; }
    else if publish_bib_core::find_bib(entry, 0, "@inproceedings{") == 0 { kind = 3; }
    else { return BibEntry { ok: false, rc: 1, .. }; }

    if !publish_bib_core::braces_balanced(entry) {
        return BibEntry { ok: false, rc: 2, .. };
    }
    if publish_bib_core::find_bib(entry, 0, "author=") < 0 {
        return BibEntry { ok: false, rc: 3, .. };
    }
    if publish_bib_core::find_bib(entry, 0, "title=") < 0 {
        return BibEntry { ok: false, rc: 3, .. };
    }
    return BibEntry { ok: true, rc: 0, entry_kind: kind };
}
