# 有限域契约验证

- 实现提交 `932390d30805e688b61429098689ff6193ec712b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界 ASCII 前缀树，维护节点边表、终结标记与子树词数统计，支持插入去重、精确查找与前缀匹配词数查询。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 11 个，为假的有 5 个。
- 输入边界为词典 {cat, car, cart, dog} 上查询空前缀、命中前缀、未命中前缀与非法控制字符前缀，核对精确计数与错误诊断。
- 契约文件 SHA-256 为 `deb4d47f7e97b21d02b931c737e441c1934431107c29570b27564449e7c2ad37`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if node < 0 { matches = 0; return 0; }` 改为 `if node <= 0 { matches = 0; return 0; }` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
