# CLAUDE.md - 项目知识库工作手册

本文件定义仓库工作流。文件名是历史命名；Codex、Cursor、Claude 和其它工具都应遵守同一规则。

## 0. 本仓是什么

本仓是私有项目知识库，不是产品代码仓。

它存放：

- 原始输入证据
- 提炼后的 wiki 知识
- 架构和产品决策
- 规格和实施契约
- 问题和事故
- 交接和验证证据

## 1. 三层模型

| 层 | 谁写 | 可变性 | 何时改 |
|---|---|---|---|
| `CLAUDE.md` / 规则 | 人类，或按要求由 AI 提议 | 慢变 | 工作流或治理规则变化 |
| `raw/` | 人类或工具 | 只追加 | 新来源材料进入 |
| `wiki/` | AI 和人类 | 高频演化 | ingest、查询、重构、交付 |

`raw/` 下已有文件是不可变证据，不得重写。

## 2. Wiki 元数据

每篇 `wiki/**/*.md` 文档都必须包含 frontmatter。见 `wiki/meta/schema.md`。

最小格式：

```yaml
---
doc_id: example-doc
title: 示例文档
description: 用于自动索引的一句话摘要
status: draft
updated: 2026-07-07
---
```

## 3. 工作流

### 输入沉淀

按 `wiki/meta/sop-input-routing.md` 执行。

最小动作：

1. 将来源材料保存到 `raw/<category>/`。
2. 识别类型：需求、bug、想法、决策、证据、事故。
3. 更新或新建对应 wiki 文档，并写 `sources:`。
4. 更新 `wiki/log.md`。
5. 运行 `bash tools/build-index.sh && bash tools/wiki-lint.sh`。

### 查询回答

1. 从 `wiki/meta/index.md` 开始。
2. 阅读相关 wiki 文档。
3. 回答时引用来源文档。
4. 如果回答产生了耐久知识，把它回填到 wiki。

### 交付

使用 `wiki/meta/sop-increment-delivery.md`。

### 收尾

使用 `wiki/meta/sop-session-closeout.md`。

## 4. 命名

- wiki 文件名使用小写英文、数字、`_` 和 `-`。
- `doc_id` 使用 kebab-case，且全库唯一。
- spec 使用 slug 标识：`spec-<slug>.md`。
- ADR 在 `wiki/adr.md` 内保持编号。

## 5. 校验

改完 wiki 后：

```bash
bash tools/build-index.sh
bash tools/wiki-lint.sh
```

修改模板框架时，还要更新 `wiki/meta/template-extraction-progress.md`。

交接前：

```bash
git status --short --branch
bash tools/build-index.sh
bash tools/wiki-lint.sh
```

## 6. 安全

- 永不提交密钥。
- 私有策略和客户材料不得进入公开仓库。
- 不把对话上下文当耐久真相。
- 如果某个决策以后还重要，就写入 `wiki/`。
