import std;
import text_trie from "..";

fn main() {
    var t = text_trie::Trie { .. };
    assert(text_trie::insert_word(t, "cat") == 0);
    assert(text_trie::insert_word(t, "car") == 0);
    assert(text_trie::insert_word(t, "cart") == 0);
    assert(text_trie::insert_word(t, "car") == 0);
    // 01: prefix counts including empty prefix
    var cnt: i64 = 0;
    assert(text_trie::search_prefix(t, "ca", cnt) == 0 && cnt == 3);
    assert(text_trie::search_prefix(t, "car", cnt) == 0 && cnt == 2);
    assert(text_trie::search_prefix(t, "", cnt) == 0 && cnt == 3);
    assert(text_trie::search_prefix(t, "z", cnt) == 0 && cnt == 0);

    // 02: control byte diagnostic
    var bad: u8[>..] = [];
    bad.push(7);
    let rc_bad = text_trie::search_prefix(t, bad[..], cnt);
    assert(rc_bad == 1 && text_trie::trie_diagnostic(rc_bad) == "invalid non-printable byte");

    // 03: isolated trie replay
    var t2 = text_trie::Trie { .. };
    assert(text_trie::insert_word(t2, "kense") == 0);
    assert(text_trie::search_prefix(t2, "ken", cnt) == 0 && cnt == 1);

    // 04: trie capacity exceeded
    var tf = text_trie::Trie { .. };
    let rc_cap = text_trie::insert_word(tf, "01234567890123456789012345678901234567890123456789012345678901234");
    assert(rc_cap == 2 && text_trie::trie_diagnostic(rc_cap) == "trie capacity exceeded");
    assert(text_trie::trie_diagnostic(0) == "ok");
    print("E2E OK");
}
