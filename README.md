# k-font-freetype

K1285 · 字形栅格化 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 字形位图栅格化预算器，按字号、DPI 与灰度/子像素渲染模式计算位图宽高与像素缓冲字节数。

## 架构与安装

根门面 [`font_freetype.k`](font_freetype.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import font_freetype;`：

```sh
k add kense-labs/k-font-freetype --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](font_freetype.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：字号、DPI、渲染模式与字形索引共 48 组栅格化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
