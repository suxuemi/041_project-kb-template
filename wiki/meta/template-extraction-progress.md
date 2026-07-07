---
doc_id: meta-template-extraction-progress
title: 模板抽取进度
description: 将通用框架逻辑抽取进项目知识库模板的审查台账
status: draft
confidence: high
phase: both
updated: 2026-07-07
owner: "@team"
---

# 模板抽取进度

从真实项目抽取框架逻辑到本模板时，使用本台账。

目标：保留可复用机制，移除项目专属假设，并在审查后验证每个产物。

## 审查状态

| 状态 | 含义 |
|---|---|
| `已起草` | 已有初始通用版本 |
| `已审查` | 已审查通用性和项目专属泄漏 |
| `待完善` | 已存在，但太薄或太项目专属 |
| `阻塞` | 需要负责人决策 |
| `完成` | 已通用化、已验证、已索引 |

## 产物台账

| 产物 | 用途 | 状态 | 备注 |
|---|---|---|---|
| `AGENTS.md` | 跨工具入口说明 | 已审查 | 指向核心 SOP 和校验 |
| `CLAUDE.md` | 主工作手册 | 已审查 | 通用三层模型和工作流 |
| `CONTEXT.md` | 项目专属快速入口 | 已审查 | 占位结构已审查，具体内容由下游项目填写 |
| `wiki/meta/sop-input-routing.md` | raw 到 wiki 的输入路由 | 已审查 | 已作为通用 SOP 加入 |
| `wiki/meta/sop-increment-delivery.md` | 交付闸 | 已审查 | 已从提纲扩展为可执行 SOP |
| `wiki/meta/sop-multi-session.md` | 并行工作协调 | 已审查 | 包含框架改动规则 |
| `wiki/meta/sop-session-closeout.md` | 收尾和交接 | 已审查 | 已作为通用 SOP 加入 |
| `wiki/meta/sop-framework-extraction.md` | 框架抽取流程 | 已审查 | 固化逐个审查、去项目化、校验和台账更新 |
| `wiki/meta/sop-review.md` | 审查流程 | 已审查 | 固化证据优先、BLOCK/WARN/PASS、角色边界和修复闭环 |
| `wiki/meta/check-mechanism-map.md` | 检查机制地图 | 已审查 | 对齐人工规则、机器检查和对抗审查边界 |
| `wiki/meta/schema.md` | wiki 元数据字段规范 | 已审查 | 最小 lint 兼容字段规范 |
| `wiki/specs/_template.md` | 规格契约模板 | 已审查 | 已补 G0、权限、数据、验收、风险和验证 |
| `wiki/issues/_template.md` | 问题模板 | 已审查 | 已补状态、非目标和关闭条件 |
| `wiki/_constitution/code-architecture.md` | 代码架构规则 | 已审查 | 通用，产品代码脚本指针由下游项目补 |
| `wiki/_constitution/design-standards.md` | UI/设计规则 | 已审查 | 通用，刻意比来源项目更轻 |
| `wiki/meta/project-adoption-checklist.md` | 项目采用清单 | 已审查 | 新项目复制模板后的执行清单 |
| `tools/build-index.sh` | 生成 wiki 和 ADR 索引 | 已审查 | 兼容 Bash 3 |
| `tools/wiki-lint.sh` | 元数据、doc_id、密钥检查 | 已审查 | 兼容 Bash 3 |
| `tools/check-links.sh` | 本地 Markdown 链接检查 | 已审查 | 已接入工具测试、pre-commit 和 CI |
| `tools/check-template-leakage.sh` | 模板来源词泄漏检查 | 已审查 | 通过可配置词表防止项目专属词进入模板 |
| `.github/workflows/wiki-ci.yml` | CI 兜底 | 已审查 | 运行索引、lint、链接检查和工具测试 |

## 下一轮审查

1. 根据第一个真实采用项目，补充缺失 SOP。
2. 观察哪些中文说明仍容易被误解，再回填到本台账。
3. 如链接检查或模板泄漏检查误报较多，再补充允许列表机制。
