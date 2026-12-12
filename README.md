# k-proc-group

K 语言的进程组管理库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

最多 32 个已接管子进程，逐句柄发信号并统一回收。未使用系统 PGID，不包含未登记的后代。

## 使用

```k
import proc_group from "kense-labs/k-proc-group@main";
```

[实际接口](proc_group.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举三次登记零、负数或两个正句柄，与去重参考模型对照。模型中虚拟句柄不发信号。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
