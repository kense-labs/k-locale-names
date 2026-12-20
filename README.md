# k-locale-names

K1313 · 姓名顺序规则 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

人名姓氏与名字区域排序引擎，按东亚（姓前无空格）与西方（名前带空格）规则拼接完整显示名。

## 架构与安装

根门面 [`locale_names.k`](locale_names.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_names;`：

```sh
k add kense-labs/k-locale-names --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_names.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：区域风格（zh/ja/en）与姓名片段共 36 组姓名排序验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
