# 有限域契约验证

- 实现提交 `3109e03d9b0fefd6683ca6069ff535d356f4e216`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为最多 32 个已接管子进程，逐句柄发信号并统一回收。未使用系统 PGID，不包含未登记的后代。
- [独立判据及枚举](model.k) 生成 192 个观察值，期望为真的有 74 个，为假的有 118 个。
- 输入边界为枚举三次登记零、负数或两个正句柄，与去重参考模型对照。模型中虚拟句柄不发信号。
- 契约文件 SHA-256 为 `c96c3bded6361fb2b9d725e3445490ed3733d662f8ecc352e9ade25e2cd766e3`。

## 结果

```text
states: 383 generated, 192 distinct, 0 left on queue, depth 2
actions (times enabled): Done=191 Evaluate=191
VERDICT: PASS
states: 385 generated, 193 distinct, 0 left on queue, depth 2
actions (times enabled): Done=192 Evaluate=192
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for i in g.n { if g.ids[i] == id { return "duplicate"; } } return "";` 改为 `    for i in g.n { if g.ids[i] != id { return "duplicate"; } } return "";` 后，第 31 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
