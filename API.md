# 信号转事件接口

导入名为 `proc_signal`。

## 公开类型与函数

- `struct Child { id: i64, done: bool = false, code: i64 = 0, signal: i64 = 0 }`
- `signal_diagnostic(c: Child&) -> const u8[:]` — 返回句柄状态诊断信息，合法待回收时返回空串。
- `finish(c: Child&, code: i64) -> bool` — 记录子进程退出码并解析信号编号（129..159 映射为信号 1..31）。
- `is_signaled(c: Child&) -> bool` — 判断子进程是否已结束且由信号终止。
- `is_exited(c: Child&) -> bool` — 判断子进程是否已正常退出（非信号终止）。
- `signal_name(sig: i64) -> const u8[:]` — 返回标准 POSIX 信号名称（如 `"SIGTERM"`、`"SIGKILL"`），未知信号返回空串。
- `send_signal(c: Child&, sig: i32) -> bool` — 向运行中的子进程发送指定信号（1..31）。
- `terminate(c: Child&) -> bool` — 向运行中的子进程发送 `SIGTERM` (15)。
- `kill(c: Child&) -> bool` — 向运行中的子进程发送 `SIGKILL` (9)。
- `wait_signal(c: Child&, ms: i32) -> bool` — 在指定超时毫秒内轮询并回收子进程退出与信号事件。

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为信号转事件构造最小有效进程描述与事件，调用 wait_signal。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
