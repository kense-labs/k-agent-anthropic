# k-agent-anthropic

K1763 · 消息接口适配 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Anthropic Messages 接口请求校验与预算扣减适配器，校验 user/assistant 交替角色序列与 max_tokens 预算。

## 架构与安装

根门面 [`agent_anthropic.k`](agent_anthropic.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_anthropic;`：

```sh
k add kense-labs/k-agent-anthropic --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_anthropic.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：角色序列合法性、max_tokens 与剩余令牌预算组合共 24 组状态，预算不足时拒绝发送且不扣费。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
