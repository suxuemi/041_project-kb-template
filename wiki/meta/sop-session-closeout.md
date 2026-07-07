---
doc_id: meta-sop-session-closeout
title: 会话收尾 SOP
description: 干净结束工作的标准收尾格式和校验清单
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 会话收尾 SOP

有实质工作要结束前，按本 SOP 收尾。

## 必跑检查

运行与工作匹配的检查：

```bash
git status --short --branch
bash tools/build-index.sh
bash tools/wiki-lint.sh
```

如果工具或框架脚本发生变化：

```bash
bash tools/run-tool-tests.sh
```

如果产品代码发生变化，运行产品代码仓定义的测试套件。

## 收尾报告

使用这个格式：

```text
状态：
- 分支 / worktree：
- 脏文件：
- ahead/behind：

已完成：
- 文件或功能：
- 证据：

校验：
- 命令：
- 结果：

未触碰：
- 显式非目标或受保护文件：

未完成缺口：
- 剩余问题或未验证声明：

下一步：
- 下一个具体动作：
```

## 交接文件

出现以下情况时，在 `wiki/handoffs/` 下创建交接文件：

- 工作无法在一个会话内完成
- 分支存在未合并工作
- 人类或另一个 agent 需要精确重启说明
- 校验不完整
- 存在已知阻塞

交接文件最小内容：

- 当前状态
- 分支 / worktree
- 已改文件
- 已完成内容
- 未完成内容
- 已运行命令
- 仍需运行命令
- 非目标和红线
