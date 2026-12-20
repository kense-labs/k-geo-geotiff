# k-geo-geotiff

K1814 · 地理栅格读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GeoTIFF 地理栅格头文件解析，校验 II/MM 字节序标识、TIFF 魔数 42、宽高维度、像素分辨率与行列越界检测。

## 架构与安装

根门面 [`geo_geotiff.k`](geo_geotiff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_geotiff;`：

```sh
k add kense-labs/k-geo-geotiff --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_geotiff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：大小端、TIFF 魔数、栅格尺寸与波段数共 24 组 GeoTIFF 读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
