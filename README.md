# k-time-stopwatch

K0053 · 分段计时 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单调分段秒表状态机，支持启动、暂停、继续与分段计时，拒绝未运行分段与时钟回退，确保各分段之和严格等于累计总时长。

## 架构与安装

根门面 [`time_stopwatch.k`](time_stopwatch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_stopwatch;`：

```sh
k add kense-labs/k-time-stopwatch --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_stopwatch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：运行/暂停状态搭配时间增量 -2..5，验证时钟回退拒绝、零增量分段合法与分段累加恒等式。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
