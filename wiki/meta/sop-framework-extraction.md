---
doc_id: meta-sop-framework-extraction
title: 框架抽取 SOP
description: 从真实项目中抽取通用逻辑、SOP、模板和工具到本知识库模板的标准流程
status: draft
confidence: high
phase: both
updated: 2026-07-07
owner: "@team"
---

# 框架抽取 SOP

从一个真实项目抽取框架逻辑到本模板时，按本 SOP 执行。

目标不是复制项目内容，而是抽取可复用机制。

## 1. 判定对象

先把待抽取内容分成四类：

| 类型 | 例子 | 落点 |
|---|---|---|
| 入口规则 | `AGENTS.md`、`CLAUDE.md`、`CONTEXT.md` | 根目录 |
| SOP | 输入路由、交付、协作、收尾、审查 | `wiki/meta/` |
| 宪法 / 标准 | 代码架构、安全、设计、版本兼容 | `wiki/_constitution/` |
| 机器闸 | lint、索引、链接检查、CI | `tools/`、`.github/`、hooks |

## 2. 抽取判断

逐条判断规则是否可复用：

| 判断 | 处理 |
|---|---|
| 所有项目都需要 | 抽成模板默认规则 |
| 多数项目需要，但细节不同 | 抽成原则 + 待填写占位 |
| 只属于来源项目 | 不抽取，留在来源项目 |
| 提到具体客户、产品、供应商、私有策略 | 不进入模板 |
| 能靠脚本检查 | 优先做机器闸，不只写 SOP |
| 只能靠人判断 | 写清证据包和评审标准 |

## 3. 审查动作

每个 artifact 按下面顺序审查：

1. 读来源内容。
2. 删除项目专属名词和私有策略。
3. 保留通用结构、顺序和检查点。
4. 改成中文说明。
5. 写入模板对应文件。
6. 更新 `wiki/meta/template-extraction-progress.md`。
7. 运行验证。

## 4. 状态定义

台账状态只能使用：

- `已起草`：已有可读初版，但还没有完整审查。
- `已审查`：已检查通用性、中文、项目专属泄漏和校验。
- `待完善`：知道缺什么，但不阻塞当前模板使用。
- `阻塞`：需要负责人决策。
- `完成`：已审查、已验证、已接入索引或工具链。

## 5. 必跑验证

每一批框架抽取后运行：

```bash
bash tools/build-index.sh
bash tools/wiki-lint.sh
bash tools/check-links.sh
bash tools/run-tool-tests.sh
```

再扫项目专属词：

```bash
rg -n "项目专属词1|项目专属词2" .
```

如果模板要求全中文，再扫明显英文正文：

```bash
rg -n "\\b(This|Use|Generated|Template|Rules|Before|Every|TODO)\\b" *.md wiki || true
```

## 6. 收尾

收尾必须报告：

- 抽取了哪些 artifact
- 哪些状态从 `已起草` 变为 `已审查` 或 `完成`
- 跑过哪些命令
- 还剩哪些 `待完善` 或 `阻塞`

