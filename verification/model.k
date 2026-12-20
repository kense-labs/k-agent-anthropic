import std;
import agent_anthropic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for alt in 0..2 {
        let roles = if alt == 1 { [1, 2, 1] } else { [1, 1, 1] };
        for bud in 8..13 {
            let res = agent_anthropic::send_messages(roles[..], 6, 4, bud);
            let expected = alt == 1 && bud >= 10;
            let post = if expected {
                res.rc == 0 && res.spent_tokens == 10 && res.remaining_budget == bud - 10
            } else {
                res.rc > 0 && res.remaining_budget == bud
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
