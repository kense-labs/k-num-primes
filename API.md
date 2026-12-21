# 素数筛选接口草案

建议导入名为 `num_primes`。以下为讨论用伪签名，未承诺 K ABI。

```text
is_prime(n: i64) -> bool
sieve(limit: i64, out_primes: i64[>..]&, count: i64&) -> i64
next_prime(n: i64) -> i64
prev_prime(n: i64) -> i64
nth_prime(n: i64) -> i64
prime_factors(n: i64, out_factors: i64[>..]&, count: i64&) -> i64
prime_count(limit: i64) -> i64
primes_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为素数筛选构造最小有效带精度的数值，调用 sieve。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
