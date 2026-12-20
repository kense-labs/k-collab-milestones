# k-collab-milestones

K1916 · 里程碑管理 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

项目里程碑进度版本化更新器，校验完成项不超过总项数、计算完成百分比并拦截过期版本并发覆盖。

## 架构与安装

根门面 [`collab_milestones.k`](collab_milestones.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_milestones;`：

```sh
k add kense-labs/k-collab-milestones --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_milestones.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：完成项越界、总项数非法与乐观锁版本共 16 组里程碑更新验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
