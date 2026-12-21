# 进程组管理接口

导入名为 `proc_group`。

## 公开类型与函数

- `struct Group { ids: i64[32] = [0; 32], n: i64 = 0, closed: bool = false }`
- `group_diagnostic(g: Group&, id: i64) -> const u8[:]` — 校验成员句柄是否可加入进程组，合法返回空串。
- `contains(g: Group&, id: i64) -> bool` — 判断句柄 `id` 是否在进程组中。
- `add(g: Group&, id: i64) -> bool` — 将未重复且合法的进程句柄加入进程组。
- `remove(g: Group&, id: i64) -> bool` — 从未关闭的进程组中移除指定句柄。
- `count(g: Group&) -> i64` — 返回当前进程组内成员数量。
- `is_closed(g: Group&) -> bool` — 判断进程组是否已回收关闭。
- `signal_group(g: Group&, sig: i32) -> i64` — 向进程组内所有成员发送指定信号（1..31），返回成功发送数。
- `terminate_group(g: Group&) -> i64` — 向进程组广播 `SIGTERM` (15)。
- `kill_group(g: Group&) -> i64` — 向进程组广播 `SIGKILL` (9)。
- `reap(g: Group&) -> i64` — 回收并关闭组内所有子进程，标记进程组为已关闭。

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为进程组管理构造最小有效进程描述与事件，调用 signal_group。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
