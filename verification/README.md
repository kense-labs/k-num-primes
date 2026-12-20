# 有限域契约验证

- 实现提交 `7eecb57794d560b1afd58eff9c672a8ac0160e3e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为埃拉托斯特尼素数筛(范围 0..512)，按升序返回不超过 limit 的全部素数与计数，并与试除法素性判定相互校验。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 12 个，为假的有 4 个。
- 输入边界为边界上限 {-2,-1,0,1,2,3,10,30,100,512,513}，核对合法边界(含 0 与 1 返回空集)、严格递增与全部素性。
- 契约文件 SHA-256 为 `e018c872a03aab725867dfeadfecb09738f3d439fa9a5f8beff7681d4d76b217`。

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

在临时副本把 `if limit < 0 || limit > 512` 改为 `if limit < 2 || limit > 512` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
