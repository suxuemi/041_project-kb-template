---
doc_id: con-code-architecture
title: 代码架构宪法
description: 模块化、可导航、可测试代码库的工程约定
status: draft
confidence: medium
phase: target
updated: 2026-07-07
owner: "@team"
---

# 代码架构宪法

创建或修改产品代码时读本文件。

## 原则

- 分层单向：route/handler -> service/domain -> repository/storage。
- handler 保持薄，不写业务主体。
- 存储访问集中到 repository。
- 租户、用户、安全上下文在边界注入。
- 优先按功能建模块，不往大型共享文件继续堆。
- 高风险逻辑必须有测试：认证、权限、迁移、计费、数据一致性、外部副作用。

## 文件大小和归属

- 新功能优先从功能模块开始。
- 文件超过约 400 行，或明显有多个职责时，先拆再加行为。
- 多人或多 agent 要碰同一文件时，先拆文件，或串行处理。

## 模块头

产品代码源文件建议加机器可读头：

```ts
/**
 * @module    feature/ExampleModule
 * @does      一句话职责
 * @touch-for 哪类改动应该碰这个文件
 */
```

用这些头生成产品代码仓的 `ARCHITECTURE.md`。

## 注释

解释为什么，不复述做了什么。

导出函数或非平凡函数如果包含业务规则、副作用、安全边界或反直觉取舍，要写函数级说明。
