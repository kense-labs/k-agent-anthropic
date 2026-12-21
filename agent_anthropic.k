namespace agent_anthropic;

import std;
import .internal.agent_anthropic_core;

struct MessageReceipt {
    ok:               bool = false,
    rc:               i64  = 0,
    spent_tokens:     i64  = 0,
    remaining_budget: i64  = 0,
    stop_reason:      i64  = 0, // 1=end_turn, 2=max_tokens
}

inline fn anthropic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "roles must start/end with user(1) and alternate with assistant(2)"; }
    if rc == 2 { return "invalid prompt_tokens or max_tokens"; }
    return "token budget exhausted: request blocked";
}

// roles: 1=user, 2=assistant
inline fn send_messages(roles: const i64[:], prompt_tokens: i64, max_tokens: i64, budget_left: i64) -> MessageReceipt {
    if !agent_anthropic_core::roles_alternate(roles) {
        return MessageReceipt { ok: false, rc: 1, remaining_budget: budget_left, .. };
    }
    if prompt_tokens < 1 || max_tokens < 1 {
        return MessageReceipt { ok: false, rc: 2, remaining_budget: budget_left, .. };
    }
    let need = prompt_tokens + max_tokens;
    if need > budget_left {
        return MessageReceipt { ok: false, rc: 3, remaining_budget: budget_left, .. };
    }
    return MessageReceipt {
        ok:               true,
        rc:               0,
        spent_tokens:     need,
        remaining_budget: budget_left - need,
        stop_reason:      1,
    };
}
