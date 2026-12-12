# 文献条目解析设计

## 责任范围

在内容出版场景中处理出版文档和目标格式，仅负责文献条目解析，向调用方交付页面或出版资源。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/publish.md)。

## 技术路径

- 建议采用独立设计。先核对 kantor 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-doc-yaml](https://github.com/kense-labs/k-doc-yaml)」。这些引用只用于设计评审，不代表运行时依赖。
- 调用 `parse_reference` 时的约束为「缺少字体或外部资源时保留诊断」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
