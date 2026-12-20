# k-build-reproducible

K0894 · 产物一致性比较 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

可重现构建产物一致性比较器，对比两次隔离构建的字节长度与摘要指纹，区分长度漂移与内容漂移并给出严格通过判定。

## 架构与安装

根门面 [`build_reproducible.k`](build_reproducible.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_reproducible;`：

```sh
k add kense-labs/k-build-reproducible --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_reproducible.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两次构建字节数与摘要组合共 32 组一致性校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
