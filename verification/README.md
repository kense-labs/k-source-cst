# 有限域契约验证

- 实现提交 `a0c18cd64e1059bba0f64dbbc0e5e398d684388a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为保留注释与空白的具体语法树（CST）字节区间替换器，严格校验 [start, end] 偏移边界并无损拼接前后文与替换片段。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 15 个，为假的有 15 个。
- 输入边界为源码串与合法/越界/反转起止偏移共 32 组无损区间替换验证。
- 契约文件 SHA-256 为 `35f4d4a1b04bace367cd1abff17045ff63b78ffc08b10eb878e5ebc282aff37d`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if start < 0 || end < start || end > src.len {` 改为 `    if start < 0 || end > src.len {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
