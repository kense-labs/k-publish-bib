import std;
import publish_bib from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let entries: const u8[:][16] = [
        "@article{a,author={X},title={Y}}",
        "@book{b,author={X},title={Y}}",
        "@inproceedings{c,author={X},title={Y}}",
        "@article{a,author={X}}",
        "@article{a,title={Y}}",
        "@article{a,author={X},title={Y}",
        "@misc{m,author={X},title={Y}}",
        "",
        "@book{k1,title={T},author={A}}",
        "@article{k2,author={A},title={T},year={2026}}",
        "@book{k3,author={A},title={T}}}",
        "@inproceedings{k4,author={A}}",
        "@article{k5,title={T}}",
        "@inproceedings{k6,author={A},title={T}}",
        "@book{k7,author={A},title={T}",
        "article{k8,author={A},title={T}}",
    ];
    let exps: const bool[16] = [
        true, true, true,
        false, false, false, false, false,
        true, true, false, false, false, true, false, false,
    ];
    for i in 0..16 {
        let r = publish_bib::parse_reference(entries[i]);
        let post = if exps[i] { r.rc == 0 && r.entry_kind >= 1 && r.entry_kind <= 3 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
