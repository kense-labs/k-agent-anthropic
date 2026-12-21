namespace agent_anthropic_core;

import std;

inline fn roles_alternate(roles: const i64[:]) -> bool {
    if roles.len < 1 || roles[0] != 1 { return false; }
    for i in 1..roles.len {
        if roles[i] != 1 && roles[i] != 2 { return false; }
        if roles[i] == roles[i - 1] { return false; }
    }
    return roles[roles.len - 1] == 1;
}
