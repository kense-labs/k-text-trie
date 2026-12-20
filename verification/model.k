import std;
import text_trie from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var t = text_trie::Trie { .. };
    let _ = text_trie::insert_word(t, "cat");
    let _ = text_trie::insert_word(t, "car");
    let _ = text_trie::insert_word(t, "cart");
    let _ = text_trie::insert_word(t, "dog");

    var k: i64 = 0;
    for i in 0..16 {
        var q: u8[>..] = [];
        var want_ok = true;
        var exp_cnt: i64 = 0;
        if i == 0 { q.append(""); exp_cnt = 4; }
        else if i == 1 { q.append("c"); exp_cnt = 3; }
        else if i == 2 { q.append("ca"); exp_cnt = 3; }
        else if i == 3 { q.append("car"); exp_cnt = 2; }
        else if i == 4 { q.append("cart"); exp_cnt = 1; }
        else if i == 5 { q.append("cat"); exp_cnt = 1; }
        else if i == 6 { q.append("d"); exp_cnt = 1; }
        else if i == 7 { q.append("dog"); exp_cnt = 1; }
        else if i == 8 { q.append("do"); exp_cnt = 1; }
        else if i == 9 { q.append("dogs"); exp_cnt = 0; }
        else if i == 10 { q.append("x"); exp_cnt = 0; }
        else if i == 11 { q.push(0); want_ok = false; }
        else if i == 12 { q.push(10); want_ok = false; }
        else if i == 13 { q.push(31); want_ok = false; }
        else if i == 14 { q.push(127); want_ok = false; }
        else { q.append("a"); q.push(1); want_ok = false; }

        var got: i64 = -1;
        let rc = text_trie::search_prefix(t, q[..], got);
        var post = true;
        if want_ok {
            if rc != 0 || got != exp_cnt { post = false; }
        } else {
            if rc == 0 || got != 0 { post = false; }
        }
        law(k, want_ok, rc == 0, post);
        k += 1;
    }
}
