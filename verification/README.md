# 有限域契约验证

- 实现提交 `1b835ea764e31ca0b9a33ae3052e612ab0cbf967`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为单调分段秒表状态机，支持启动、暂停、继续与分段计时，拒绝未运行分段与时钟回退，确保各分段之和严格等于累计总时长。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 12 个，为假的有 24 个。
- 输入边界为运行/暂停状态搭配时间增量 -2..5，验证时钟回退拒绝、零增量分段合法与分段累加恒等式。
- 契约文件 SHA-256 为 `de98e09f0187f343f88533117aaf8b325f823775669ae686aa2d7748f5a69345`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if now_ns < sw.last_ns` 改为 `if now_ns <= sw.last_ns` 后，第 20 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
