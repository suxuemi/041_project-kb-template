---
doc_id: con-security
title: 安全规则
description: 密钥处理、仓库边界、权限和安全红线
status: draft
confidence: medium
phase: both
updated: 2026-07-07
owner: "@team"
---

# 安全规则

## 密钥

- 不提交密钥、token、`.env`、私钥、cookie 或生产凭据。
- 只提交 `.env.example`。
- 客户数据不得进入公开仓库。

## 仓库边界

定义哪些仓库是私有、公开或客户可见。

| 仓库 | 边界 |
|---|---|
| 待填写 | 待填写 |

## 权限

每个功能都要定义：

- 谁能看
- 谁能改
- 适用什么数据范围
- 需要什么审计记录
