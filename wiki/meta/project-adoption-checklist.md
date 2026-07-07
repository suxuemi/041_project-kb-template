---
doc_id: meta-project-adoption-checklist
title: 项目采用清单
description: 新项目采用本知识库模板时的逐项检查清单
status: draft
confidence: high
phase: both
updated: 2026-07-07
owner: "@team"
---

# 项目采用清单

新项目复制本模板后，按本清单逐项落地。

## 1. 项目身份

- [ ] `README.md` 写清本仓用途
- [ ] `CONTEXT.md` 写清项目是什么
- [ ] `CONTEXT.md` 写清核心术语
- [ ] `CONTEXT.md` 写清相关仓库和公私边界

## 2. 基础规则

- [ ] `wiki/_constitution/scope.md` 写清做什么和不做什么
- [ ] `wiki/_constitution/security.md` 写清密钥、客户数据和仓库边界
- [ ] `wiki/_constitution/code-architecture.md` 对齐产品代码仓
- [ ] `wiki/_constitution/design-standards.md` 对齐项目 UI 风格和 token 来源

## 3. 工作流

- [ ] `wiki/meta/sop-input-routing.md` 可执行
- [ ] `wiki/meta/sop-increment-delivery.md` 可执行
- [ ] `wiki/meta/sop-multi-session.md` 可执行
- [ ] `wiki/meta/sop-session-closeout.md` 可执行
- [ ] `wiki/meta/work-claims.md` 有负责人使用

## 4. 机器闸

- [ ] `bash tools/build-index.sh` 通过
- [ ] `bash tools/wiki-lint.sh` 通过
- [ ] `bash tools/check-links.sh` 通过
- [ ] `bash tools/check-template-leakage.sh` 通过；如果项目已正式采用模板，先按项目边界调整 `tools/template-blocklist.txt`
- [ ] `bash tools/run-tool-tests.sh` 通过
- [ ] 如使用 git，运行 `bash tools/install-hooks.sh`
- [ ] 如使用 GitHub，确认 `.github/workflows/wiki-ci.yml` 已启用

## 5. 首批内容

- [ ] `wiki/adr.md` 至少有初始化 ADR
- [ ] `wiki/log.md` 有初始化记录
- [ ] `wiki/meta/backlog-active.md` 有首批待办
- [ ] 如已有需求，建立 `wiki/specs/active/spec-<slug>.md`
- [ ] 如已有 bug，建立 `wiki/issues/issue-<slug>.md`
