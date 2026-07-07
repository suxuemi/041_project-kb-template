# 项目知识库模板

这是一个可复用的项目知识库骨架，用于产品、设计、工程和 AI 协作。

它不是产品代码模板。它的作用是把决策、需求、架构、问题、交接和验证证据从易丢失的对话上下文里沉淀到 git 仓库。

## 用途

这个模板适合用来搭建一个项目的“研发知识库 / 决策库 / AI 协作入口”。

它解决的问题：

- 新同事或新 AI 会话不知道从哪里读项目背景。
- 需求、bug、截图、决策只留在聊天里，后续找不到。
- ADR、spec、issue、SOP 分散，缺少统一索引。
- 多人或多 agent 并行时容易撞文件、重复造轮子。
- 文档改了但索引、链接、元数据没有校验。
- 从成熟项目抽取方法论时，容易把业务内容和通用框架混在一起。

它适合：

- 新产品或内部系统从 0 建项目知识库。
- 已有项目补一套 AI 可读的研发 wiki。
- 把一个成熟项目的 SOP、交付流程、设计标准抽成团队通用模板。
- 给 Codex、Claude、Cursor 等不同工具提供同一套入口规则。

它不适合：

- 直接当产品代码脚手架。
- 存放密钥、客户私密原文或生产数据。
- 替代产品代码仓的测试、构建和部署流程。

## 开始使用

### 1. 复制模板

克隆模板仓库到新项目知识库目录：

```bash
git clone https://github.com/suxuemi/project-kb-template.git /path/to/new-project-kb
cd /path/to/new-project-kb
```

如果新项目要使用自己的 git 历史：

```bash
rm -rf .git
git init
git add .
git commit -m "chore: initialize project knowledge base"
```

### 2. 填写项目入口

按顺序改这几个文件：

1. `README.md`：写清这个知识库服务哪个项目。
2. `CONTEXT.md`：填写项目是什么、核心术语、相关仓库和真相源。
3. `wiki/_constitution/scope.md`：写清范围内和范围外。
4. `wiki/_constitution/security.md`：写清公私仓边界、密钥和数据红线。
5. `wiki/meta/project-adoption-checklist.md`：逐项勾新项目采用清单。

### 3. 建第一批耐久知识

至少补齐：

- `wiki/adr.md`：初始化决策和关键方向。
- `wiki/log.md`：初始化记录。
- `wiki/meta/backlog-active.md`：当前待办。
- 如已有需求，复制 `wiki/specs/_template.md` 到 `wiki/specs/active/spec-<slug>.md`。
- 如已有 bug，复制 `wiki/issues/_template.md` 到 `wiki/issues/issue-<slug>.md`。

### 4. 运行校验

```bash
bash tools/build-index.sh
bash tools/wiki-lint.sh
bash tools/check-links.sh
bash tools/check-template-leakage.sh
bash tools/run-tool-tests.sh
```

安装本地 git hook：

```bash
bash tools/install-hooks.sh
```

## 初始化和自动化边界

同事拿到仓库后，SOP 已经在仓库里，不需要额外安装。需要手动做的是初始化项目内容、安装本地 hook、运行校验。

最小初始化：

```bash
git clone https://github.com/suxuemi/project-kb-template.git my-project-kb
cd my-project-kb
bash tools/install-hooks.sh
bash tools/run-tool-tests.sh
```

不会自动发生的事：

- 不会自动安装 Codex、Claude、Cursor 或其它工具的 skill。
- 不会自动读取所有 SOP；不同 AI 工具的入口文件识别能力不同。
- 不会自动创建项目专属 spec、ADR、issue 或 backlog。
- 不会自动替你判断公开仓库和私有材料的边界。

使用约定：

- `AGENTS.md` 是跨工具入口；让同事和 AI 先读它。
- `CLAUDE.md` 是完整工作手册；文件名是历史命名，不只给 Claude 用。
- `wiki/meta/*.md` 里的 SOP 是主路径；skill 只能作为可选增强。
- 本仓默认不放 `.claude/skills/`，避免把某一个工具的机制绑死到通用模板。
- 如果团队确实要 skill，建议另建工具专属安装说明或脚本，不要默认自动安装。

## 日常使用

### 收到新输入

用户给需求、bug、截图、文档或决策时：

1. 按 `wiki/meta/sop-input-routing.md` 路由。
2. 有原始材料就先放 `raw/`。
3. 把提炼结论写入对应 wiki 文档，并写 `sources:`。
4. 更新 `wiki/log.md`。
5. 跑校验。

### 要做功能或修复

1. 按 `wiki/meta/sop-increment-delivery.md` 先跑 Step0。
2. 查已有 ADR、spec、issue，避免重复造。
3. 用 `wiki/specs/_template.md` 写清目标、非目标、权限、数据、验收和验证。
4. 实施后用证据验证。
5. 回填 log、spec、issue、ADR 或 SOP。

### 多人或多 agent 并行

1. 按 `wiki/meta/sop-multi-session.md` 执行。
2. 用独立 worktree。
3. 在 `wiki/meta/work-claims.md` 认领范围。
4. 共享文件默认只追加。

### 会话结束

按 `wiki/meta/sop-session-closeout.md` 收尾，至少报告：

- 改了什么
- 证据是什么
- 跑了哪些校验
- 哪些没碰
- 还剩什么缺口

## 核心模型

- `raw/`：不可变输入证据。只能新增，不改旧证据。
- `wiki/`：从 raw 提炼出来、持续演化的耐久知识。
- `wiki/adr.md`：追加式重大决策记录。
- `wiki/specs/active/`：当前实施规格。
- `wiki/issues/`：耐久问题记录。
- `wiki/log.md`：短日志，记录当前时间线。
- `tools/`：校验脚本和本地工作流工具。

## 优先定制

- `CONTEXT.md`：项目名、领域、术语和仓库边界。
- `wiki/_constitution/security.md`：公开/私有仓库边界和安全红线。
- `wiki/meta/sop-increment-delivery.md`：交付闸。
- `wiki/_constitution/code-architecture.md`：代码架构约定。
- `wiki/_constitution/design-standards.md`：UI 和设计标准。
- `wiki/meta/project-adoption-checklist.md`：新项目采用清单。
- `wiki/meta/sop-framework-extraction.md`：从真实项目抽取通用框架的 SOP。

## 框架审查进度

模板自带审查台账：`wiki/meta/template-extraction-progress.md`。

改造这套框架时按它推进：

1. 每个复制或编辑过的框架文档都要标记审查状态。
2. 记录它是通用、项目专属，还是仍需抽取。
3. 不把业务内容带进模板。
4. 每批修改后跑校验。

## 关键命令

```bash
# 重建自动索引
bash tools/build-index.sh

# 检查 wiki 元数据、doc_id 和疑似密钥
bash tools/wiki-lint.sh

# 检查本地 Markdown 链接
bash tools/check-links.sh

# 检查是否泄漏来源项目词
bash tools/check-template-leakage.sh

# 跑完整工具校验
bash tools/run-tool-tests.sh
```

## 许可证

本模板使用 MIT License，见 `LICENSE`。
