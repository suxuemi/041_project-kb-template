---
doc_id: meta-sop-multi-session
title: 多会话协作 SOP
description: 多个同事或 AI agent 并行工作时的规则
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 多会话协作 SOP

## 规则

- git 是耐久真相源。
- 并行实施工作使用独立 worktree。
- 多个活跃、会切分支的会话不要共用同一个 checkout。
- 使用小分支，勤合并。
- 暂时不能合并的分支也要 push。
- 不删除未合并且未 push 的分支。
- 共享文件默认只追加，除非显式协调。
- 框架/SOP 改动会影响未来所有会话，需要额外谨慎。

## 共享文件

- `wiki/log.md`
- `wiki/adr.md`
- `wiki/meta/backlog-active.md`
- `wiki/meta/work-claims.md`

## 工作认领

实施前，在 `wiki/meta/work-claims.md` 加一行。

最小字段：

| 字段 | 含义 |
|---|---|
| 日期 | 开始日期 |
| 负责人 | 人或 agent |
| 分支 / Worktree | 工作发生在哪里 |
| 范围 | 一句话说明 |
| 文件 / 模块 | 预计触碰面 |
| 状态 | active、blocked、review、done |

## 框架改动

改说明、SOP、模板、lint 脚本或 CI 时：

1. 把改动当作共享基础设施。
2. 检查 `wiki/meta/template-extraction-progress.md`。
3. 在进度台账里更新被审查或被修改的 artifact。
4. 每次只处理一个小的框架关注点。
5. 运行 `bash tools/run-tool-tests.sh`。

不要让项目专属规则漏进可复用模板。如果规则提到具体产品、客户群、供应商或私有策略，它属于下游项目，不属于本模板。

## 冲突规则

- 同文件、同时间：串行。
- 同功能、不同文件：通过 `work-claims` 协调。
- 同生成索引：所有编辑后再统一重生成并审 diff。
- 同 ADR/spec 编号或 slug：停下合并事实，不创建平行真相。
- 负责人不清楚：Step0 判橙，询问负责人。

## 收尾

报告：

- 分支和状态
- 改了哪些文件
- 校验命令和结果
- 已知未解决问题
- 下一步动作

完整收尾格式见 `wiki/meta/sop-session-closeout.md`。
