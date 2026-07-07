---
doc_id: con-versioning
title: 版本和兼容性
description: 迁移、API、客户端兼容和发布记录规则
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 版本和兼容性

- 数据库迁移默认加法优先。
- 已发布迁移不应编辑。
- 破坏性变更优先使用扩展-收缩路径。
- API 删除或改名前，先加字段并保留过渡。
- 废弃需要过渡期。
- 重大兼容性决策写入 `wiki/adr.md`。
