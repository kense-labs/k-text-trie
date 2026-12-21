namespace text_trie_core;
import std;

inline fn is_valid_ascii(s: const u8[:]) -> bool {
    for i in s.len {
        if s[i] < 32 || s[i] > 126 { return false; }
    }
    return true;
}

inline fn find_edge(from_node: i64, ch: u8, e_from: const i64[128]&, e_ch: const u8[128]&, e_to: const i64[128]&, e_count: i64) -> i64 {
    let lim = if e_count < 0 { 0 } else if e_count > 128 { 128 } else { e_count };
    for i in 0..lim {
        if e_ch[i] == ch && e_from[i] == from_node {
            return e_to[i];
        }
    }
    return -1;
}
