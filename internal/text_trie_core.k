namespace text_trie_core;
import std;

fn is_valid_ascii(s: const u8[:]) -> bool {
    for i in s.len {
        if s[i] < 32 || s[i] > 126 { return false; }
    }
    return true;
}

fn find_edge(from_node: i64, ch: u8, e_from: i64[128], e_ch: u8[128], e_to: i64[128], e_count: i64) -> i64 {
    for i in e_count {
        if e_from[i] == from_node && e_ch[i] == ch {
            return e_to[i];
        }
    }
    return -1;
}
