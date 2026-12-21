namespace text_trie;
import std;
import .internal.text_trie_core;

struct Trie {
    node_count: i64      = 1,
    edge_count: i64      = 0,
    terminal:   bool[64] = [false; 64],
    sub_words:  i64[64]  = [0; 64],
    e_from:     i64[128] = [0; 128],
    e_ch:       u8[128]  = [0; 128],
    e_to:       i64[128] = [0; 128],
}

inline fn trie_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid non-printable byte"; }
    return "trie capacity exceeded";
}

inline fn walk_node(t: const Trie&, s: const u8[:]) -> i64 {
    var cur: i64 = 0;
    for i in s.len {
        let nxt = text_trie_core::find_edge(cur, s[i], t.e_from, t.e_ch, t.e_to, t.edge_count);
        if nxt < 0 { return -1; }
        cur = nxt;
    }
    return cur;
}

inline fn insert_word(t: Trie&, word: const u8[:]) -> i64 {
    if !text_trie_core::is_valid_ascii(word) { return 1; }
    let existing = walk_node(t, word);
    if existing >= 0 && t.terminal[existing & 63] {
        return 0;
    }
    // Verify capacity before mutating
    var cur:  i64 = 0;
    var need: i64 = 0;
    for i in word.len {
        let nxt = text_trie_core::find_edge(cur, word[i], t.e_from, t.e_ch, t.e_to, t.edge_count);
        if nxt < 0 {
            need = word.len - i;
            break;
        }
        cur = nxt;
    }
    if t.node_count + need > 64 || t.edge_count + need > 128 {
        return 2;
    }
    cur = 0;
    t.sub_words[0] += 1;
    for i in word.len {
        var nxt = text_trie_core::find_edge(cur, word[i], t.e_from, t.e_ch, t.e_to, t.edge_count);
        if nxt < 0 {
            nxt = t.node_count;
            t.node_count += 1;
            let ec = t.edge_count & 127;
            t.e_from[ec] = cur;
            t.e_ch[ec] = word[i];
            t.e_to[ec] = nxt;
            t.edge_count += 1;
        }
        cur = nxt;
        t.sub_words[cur & 63] += 1;
    }
    t.terminal[cur & 63] = true;
    return 0;
}

inline fn search_prefix(t: Trie, prefix: const u8[:], matches: i64&) -> i64 {
    matches = 0;
    if !text_trie_core::is_valid_ascii(prefix) { return 1; }
    let node = walk_node(t, prefix);
    if node < 0 { matches = 0; return 0; }
    matches = t.sub_words[node & 63];
    return 0;
}
