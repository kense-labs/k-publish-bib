namespace publish_bib_core;

import std;

inline fn find_bib(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            let k = i + j; if k < 0 || k >= hay.len || hay[k] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

inline fn braces_balanced(s: const u8[:]) -> bool {
    var d: i64 = 0;
    var saw = false;
    for i in 0..s.len {
        if s[i] == 123 { d += 1; saw = true; }
        else if s[i] == 125 {
            d -= 1;
            if d < 0 { return false; }
        }
    }
    return saw && d == 0;
}
