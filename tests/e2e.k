import std;
import agent_anthropic from "..";

fn main() {
    let roles = [1, 2, 1];
    let r = agent_anthropic::send_messages(roles[..], 100, 50, 200);
    assert(r.ok && r.spent_tokens == 150 && r.remaining_budget == 50 && r.stop_reason == 1);

    let exhaust = agent_anthropic::send_messages(roles[..], 100, 50, 149);
    assert(!exhaust.ok && exhaust.rc == 3 && exhaust.remaining_budget == 149);
    assert(agent_anthropic::anthropic_diagnostic(exhaust.rc) == "token budget exhausted: request blocked");
    print("E2E OK");
}
