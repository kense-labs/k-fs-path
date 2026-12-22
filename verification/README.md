# 有限域契约验证

- 实现提交 `550fd4d0ed2667f0479a4ece7c5913d4f9666367`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为POSIX 词法路径规范化、拼接和相对路径计算，不访问文件系统。
- [独立判据及枚举](model.k) 生成 102 个观察值，期望为真的有 57 个，为假的有 45 个。
- 输入边界为0..9 个普通层级后追加 0..9 个父目录，检验绝对路径不能越根及幂等性。
- 契约文件 SHA-256 为 `dfea052b2ea29621adfb7f40e9654d9dbb6b17be3c6ee933c81a109b5f736ee6`。

## 结果

```text
states: 203 generated, 102 distinct, 0 left on queue, depth 2
actions (times enabled): Done=101 Evaluate=101
VERDICT: PASS
states: 205 generated, 103 distinct, 0 left on queue, depth 2
actions (times enabled): Done=102 Evaluate=102
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if out.len > 1 {
                    var k = out.len - 1;` 改为 `if out.len > 2 {
                    var k = out.len - 1;` 后，第 11 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
