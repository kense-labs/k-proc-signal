# 有限域契约验证

- 实现提交 `c5fab1e572fa881b8b1f457c99189c44b04c20d3`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为对已接管的子进程轮询，并把 129 至 159 退出码解释为可能的信号。标准库无法区分同码主动退出，不监听本进程信号。
- [独立判据及枚举](model.k) 生成 258 个观察值，期望为真的有 256 个，为假的有 2 个。
- 输入边界为全部退出码及相邻非法值，成功消费只允许一次。
- 契约文件 SHA-256 为 `84f33f806c5fc6565a414cbdbde9c280b1731bf476a9d9100757abe83a20f70a`。

## 结果

```text
states: 515 generated, 258 distinct, 0 left on queue, depth 2
actions (times enabled): Done=257 Evaluate=257
VERDICT: PASS
states: 517 generated, 259 distinct, 0 left on queue, depth 2
actions (times enabled): Done=258 Evaluate=258
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    c.code = code; c.signal = if code > 128 && code <= 159 { code - 128 } else { -1 }; c.done = true; return true;` 改为 `    c.code = code; c.signal = if code >= 128 && code <= 159 { code - 128 } else { -1 }; c.done = true; return true;` 后，第 129 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
