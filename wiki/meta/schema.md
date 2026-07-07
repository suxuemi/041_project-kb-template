---
doc_id: meta-schema
title: 元数据字段规范
description: wiki 文档必填和建议元数据字段
status: final
confidence: high
phase: both
updated: 2026-07-07
owner: "@team"
---

# 元数据字段规范

每个 `wiki/**/*.md` 文件都必须包含 YAML 元数据块。

## 必填

| 字段 | 含义 |
|---|---|
| `doc_id` | 全库唯一的 kebab-case 标识 |
| `title` | 人类可读标题 |
| `description` | 自动索引用的一句话摘要 |
| `status` | `stub`、`draft`、`review`、`final` 或 `superseded` |
| `updated` | `YYYY-MM-DD` |

## 建议

| 字段 | 含义 |
|---|---|
| `confidence` | `high`、`medium` 或 `low` |
| `sources` | `raw/` 下的来源路径 |
| `phase` | `current`、`target`、`both` 或 `n/a` |
| `related` | 上游、下游、概念链接 |
| `owner` | 负责人或团队 |
| `page_type` | `concept`、`adr`、`spec`、`issue`、`sop`、`index` 等 |
| `superseded_by` | `status: superseded` 时指向替代文档的 `doc_id` |
