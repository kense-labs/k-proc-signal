# k-proc-signal

K0122 · 信号转事件 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对已接管的子进程轮询，并把 129 至 159 退出码解释为可能的信号。标准库无法区分同码主动退出，不监听本进程信号。

## 架构与安装

公开接口与实现位于 [`proc_signal.k`](proc_signal.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_signal;`：

```sh
k add kense-labs/k-proc-signal --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_signal.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：全部退出码及相邻非法值，成功消费只允许一次。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
