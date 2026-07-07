---
doc_id: meta-check-mechanism-map
title: 检查机制地图
description: 说明哪些规则靠人执行、哪些规则靠脚本或 CI 兜底
status: draft
confidence: high
phase: both
updated: 2026-07-07
owner: "@team"
---

# 检查机制地图

本页把框架规则和实际检查机制对应起来，避免“只写 SOP，没有执行机制”。

## 机制分层

| 层 | 时机 | 机制 | 目的 |
|---|---|---|---|
| L0 人工入口 | 开工前 | `AGENTS.md`、`CLAUDE.md`、`CONTEXT.md` | 让人和 AI 找到真相源 |
| L1 本地收尾 | 改完后 | `build-index`、`wiki-lint`、`check-links`、`run-tool-tests` | 在本地发现问题 |
| L2 Git hook | commit 前 | `.githooks/pre-commit` | 防止索引、lint、链接问题进入提交 |
| L3 CI | PR / push | `.github/workflows/wiki-ci.yml` | 防止绕过本地检查 |
| L4 对抗审查 | 合并前、发布前或交付前 | `wiki/meta/sop-review.md` | 找脚本不能判断的逻辑、证据和角色边界问题 |

## 当前规则覆盖

| 规则 | 人工说明 | 机器检查 |
|---|---|---|
| wiki 文档必须有元数据 | `wiki/meta/schema.md` | `tools/wiki-lint.sh` |
| `doc_id` 唯一 | `wiki/meta/schema.md` | `tools/wiki-lint.sh` |
| 不提交明显密钥 | `wiki/_constitution/security.md` | `tools/wiki-lint.sh` |
| 自动索引必须新鲜 | `README.md`、`CLAUDE.md` | `tools/build-index.sh` + CI diff |
| 本地 Markdown 链接存在 | `wiki/meta/project-adoption-checklist.md` | `tools/check-links.sh` |
| 工具链整体可跑 | `wiki/meta/project-adoption-checklist.md` | `tools/run-tool-tests.sh` |
| 来源项目词不泄漏进模板 | `wiki/meta/sop-framework-extraction.md` | `tools/check-template-leakage.sh` |
| 框架抽取状态可追踪 | `wiki/meta/template-extraction-progress.md` | 人工审查 |
| 交付必须有证据 | `wiki/meta/sop-increment-delivery.md` | 人工审查 |
| 审查结论必须有证据边界 | `wiki/meta/sop-review.md` | 对抗审查 |
| 阻断风险不得静默降级 | `wiki/meta/sop-review.md` | 对抗审查 |

## 待增强

- 根据真实项目需要添加更强的死链锚点检查。
- 根据产品代码仓添加模块地图生成检查。
- 根据 UI 技术栈添加 token 或组件漂移检查。
