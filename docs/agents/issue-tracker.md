# 任务跟踪

通过 `gh` 命令行工具操作 `ceenearn/product-earn-earnify` 的 GitHub 议题。
创建议题前，使用 `gh repo view --json nameWithOwner` 核实目标仓库。

使用 `gh issue create`、`view`、`list`、`edit` 和 `comment` 创建、查看、列出、编辑议题及发表评论。
多行内容使用 `--body-file` 提交。关闭议题前，先发表评论说明处理结果。

支持原生子议题和依赖关系时，优先使用；否则在议题正文中使用 `Part of #N` 和 `Blocked by: #N` 标记父子关系及阻塞依赖。

不将合并请求作为需求分诊入口。

<!-- 技能读取的开关，保留原始格式：
PRs as a request surface: no.
-->
