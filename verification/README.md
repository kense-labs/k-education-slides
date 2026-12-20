# 有限域契约验证

- 实现提交 `af01755776959ff3df3ceeded936126567a3e587`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为代码演示文稿切分器，按 "---" 分页符统计幻灯片页数与单页最大行数，并在超出每页行数预算时阻断。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 6 个，为假的有 10 个。
- 输入边界为单页/多页文稿、空输入与超单页行数上限共 16 组演示文稿验证。
- 契约文件 SHA-256 为 `c5688dd70dde969890ead2388e76d2efe13a2555cdc2bea1dba08228593d8692`。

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

在临时副本把 `    if max_lines_seen > max_lines_per_slide {` 改为 `    if false {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
