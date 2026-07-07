---
doc_id: con-improvement-loop
title: 持续改进回路
description: 反复出现的问题、争论和决策应该沉淀到哪里
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 持续改进回路

不要把耐久经验只留在对话里。

| 触发器 | 耐久落点 |
|---|---|
| 同一个 bug 出现第二次 | `wiki/issues/` |
| 同一个争论重复出现 | `wiki/adr.md` |
| 同一个流程反复忘记 | `wiki/meta/` SOP |
| 同一个术语反复误用 | `CONTEXT.md` 术语表或 `wiki/concepts/` |
| 决策发生变化 | 新增 ADR，并写 `supersedes` 或 `refines` |
| AI 反复误解同一指令 | `AGENTS.md` 或本手册 |

改决策时，要搜索依赖旧假设的下游文档。
