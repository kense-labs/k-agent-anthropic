import std;
import agent_anthropic from "..";

fn main() {
    let roles = [1, 2, 1];
    let r = agent_anthropic::send_messages(roles[..], 100, 50, 200);
    assert(r.ok && r.spent_tokens == 150 && r.remaining_budget == 50 && r.stop_reason == 1);

    let exhaust = agent_anthropic::send_messages(roles[..], 100, 50, 149);
    assert(!exhaust.ok && exhaust.rc == 3 && exhaust.remaining_budget == 149);
    assert(agent_anthropic::anthropic_diagnostic(exhaust.rc) == "token budget exhausted: request blocked");

    let bad_roles = [1, 1];
    let b1 = agent_anthropic::send_messages(bad_roles[..], 10, 10, 100);
    assert(!b1.ok && b1.rc == 1);
    let b2 = agent_anthropic::send_messages(roles[..], 0, 10, 100);
    assert(!b2.ok && b2.rc == 2);
    assert(agent_anthropic::anthropic_diagnostic(0) == "ok");
    assert(agent_anthropic::anthropic_diagnostic(1) == "roles must start/end with user(1) and alternate with assistant(2)");
    assert(agent_anthropic::anthropic_diagnostic(2) == "invalid prompt_tokens or max_tokens");
    print("E2E OK");
}
