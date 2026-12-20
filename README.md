# k-science-quadrature

K1630 · 高斯求积 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

2/3/4 节点 Gauss-Legendre 高斯求积，映射任意区间 [a,b] 并对最高 2n-1 次多项式精确积分。

## 架构与安装

根门面 [`science_quadrature.k`](science_quadrature.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_quadrature;`：

```sh
k add kense-labs/k-science-quadrature --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_quadrature.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：求积节点数 1..5 与区间上下限组合共 25 组状态，对照三次多项式解析积分。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
