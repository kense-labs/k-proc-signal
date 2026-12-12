# k-proc-signal

K 语言的信号转事件库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对已接管的子进程轮询，并把 129 至 159 退出码解释为可能的信号。标准库无法区分同码主动退出，不监听本进程信号。

## 使用

```k
import proc_signal from "kense-labs/k-proc-signal@main";
```

[实际接口](proc_signal.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为全部退出码及相邻非法值，成功消费只允许一次。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
