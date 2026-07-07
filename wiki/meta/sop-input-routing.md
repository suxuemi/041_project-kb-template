---
doc_id: meta-sop-input-routing
title: 输入路由 SOP
description: 如何把用户输入、文件、截图、bug、决策和想法路由进 raw 与 wiki
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 输入路由 SOP

用户或同事提供的新信息如果需要跨会话保留，就按本 SOP 处理。

## 原则

对话不耐久，git 跟踪的文件才耐久。

证据先进 `raw/`，再把提炼后的知识写入 `wiki/`。

## 路由表

| 输入类型 | 第一落点 | 耐久 wiki 落点 |
|---|---|---|
| 需求 | `raw/user_inputs/` | `wiki/specs/active/` 或功能文档 |
| Bug 报告 | `raw/user_inputs/` | `wiki/issues/issue-<slug>.md` |
| 截图 | `raw/screenshots/` | issue、spec 或设计笔记 |
| 外部文档 / API 契约 | `raw/external/` | 架构、功能或 spec 文档 |
| 决策 | 有原文时进 `raw/user_inputs/` | `wiki/adr.md` |
| 流程教训 | 有原文时进 `raw/user_inputs/` | `wiki/meta/` 或 `_constitution/` |
| 术语 / 词汇 | 有原文时进 `raw/user_inputs/` | `CONTEXT.md` 或 `wiki/concepts/` |
| 交接 | `wiki/handoffs/` | 从 `wiki/log.md` 链接 |

## 五步动作

1. 有来源材料时，先把原始输入保存到 `raw/`。
2. 给输入分类。
3. 选择耐久落点。
4. 写一段带 `sources:` 的提炼更新。
5. 更新 `wiki/log.md`，再运行校验。

## 文件命名

raw 证据使用日期：

```text
raw/user_inputs/YYYY-MM-DD-short-slug.md
raw/external/YYYY-MM-DD-provider-contract.md
raw/screenshots/YYYY-MM-DD-screen-state.png
```

wiki 使用稳定 slug：

```text
wiki/specs/active/spec-short-slug.md
wiki/issues/issue-short-slug.md
wiki/concepts/short-slug.md
```

## 不要

- 不把私有来源材料贴进公开仓库。
- 不只在对话里总结来源。
- 不重写旧 raw 证据。
- 已有 spec 应更新时，不另建平行 spec。
- 不隐藏矛盾；标出来并链接双方。
