# k-proc-group

K0125 · 进程组管理 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

最多 32 个已接管子进程，逐句柄发信号并统一回收。未使用系统 PGID，不包含未登记的后代。

## 架构与安装

公开接口与实现位于 [`proc_group.k`](proc_group.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_group;`：

```sh
k add kense-labs/k-proc-group --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_group.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举三次登记零、负数或两个正句柄，与去重参考模型对照。模型中虚拟句柄不发信号。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
