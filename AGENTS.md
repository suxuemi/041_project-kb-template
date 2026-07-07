# AGENTS.md

本仓是项目的私有研发知识库，用来沉淀研究、设计、决策和交付过程。

任何 AI 工具或同事都必须把 git + wiki 文件当作耐久真相源。对话上下文和本地记忆只能辅助定位，不能当最终依据。

## 开工先读

1. `CONTEXT.md`：项目领域、术语、仓库和真相源地图。
2. `CLAUDE.md`：知识库工作手册。文件名是历史命名，所有工具都按它执行。
3. `wiki/meta/index.md`：自动生成的文档索引。
4. `wiki/adr.md`：追加式重大决策记录。

## 硬规则

- 用户提供的需求、bug、截图、文档和决策，先进入 `raw/`，再写入带 `sources:` 的 `wiki/` 文档。
- `raw/` 下已有文件是不可变证据。只能新增证据，不重写旧证据。
- wiki 文档必须包含必填 frontmatter。见 `wiki/meta/schema.md`。
- 重大决策写入 `wiki/adr.md`。
- 正在实施的功能或改动要有 `wiki/specs/active/` 下的 spec。
- 新输入按 `wiki/meta/sop-input-routing.md` 路由。
- 实施或产品改动按 `wiki/meta/sop-increment-delivery.md` 走。
- 会话收尾按 `wiki/meta/sop-session-closeout.md` 做。
- 改完 wiki 后运行：

```bash
bash tools/build-index.sh
bash tools/wiki-lint.sh
```

## 协作

- 改共享文件前，先看 git 状态和最近日志。
- 改模板框架本身前，先看 `wiki/meta/template-extraction-progress.md`。
- 优先小步、可审查的改动。
- 并行实施时使用独立 worktree。
- `wiki/log.md`、`wiki/meta/backlog-active.md`、`wiki/adr.md` 等共享文件默认只追加；除非负责人明确要求重构。
- 不提交密钥、`.env`、本地凭据、客户私有数据或构建产物。

## 输出纪律

只给结论、证据和下一步。避免与任务无关的可选评论。
