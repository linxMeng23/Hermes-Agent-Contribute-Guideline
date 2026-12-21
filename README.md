# Hermes Agent 贡献指南

给准备向 [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent) 投稿的人。**先让维护者能重现问题，再让他能验证修复，最后指出哪些行为没有变。** 这是一份非官方中文指南，不能保证合并。

| 我现在要做什么？ | 从这里开始 |
| --- | --- |
| 判断一个问题值不值得做 | [维护者如何提 Issue、审查和合并 PR](research/README.md) |
| 报告 Bug 或提需求 | [Issue 模板：按上游表单分栏，二选一](skills/hermes-contribute/templates/issue.md) |
| 已经有 Issue，要开始改代码 | [从复现到提交](#从复现到提交) |
| 已经有 diff，要写英文 PR | [PR 模板：行为对照、验证、检查项](skills/hermes-contribute/templates/pr.md) |
| 想交给 Agent 辅助 | [安装和使用技能](#安装和使用技能) |

## 先选对问题

[上游贡献指南](https://github.com/NousResearch/hermes-agent/blob/main/CONTRIBUTING.md)把故障修复排在首位，其次是跨平台兼容等工作。我们复核了 `teknium1` 提出、并由他合并 PR 关闭的 138 个 Issue。**最值得借鉴的不是标题格式，而是如何界定一个可验证的变化。** 例如 [#86650](https://github.com/NousResearch/hermes-agent/issues/86650) 没把问题写成“重做重试机制”，而是指出重启保住了冷却截止时间，却丢了连续失败的档位。[#86719](https://github.com/NousResearch/hermes-agent/pull/86719) 就能把验收写得很具体：

| 同一聊天的操作 | 修复前 | 修复后 |
| --- | --- | --- |
| 首次失败，等冷却结束，重启后再次失败 | 回到 300 秒 | 升到 900 秒 |
| 确认恢复，之后再次失败 | 从基础档开始 | 仍从 300 秒开始 |

历史案例只说明当时的行为。开工前先做三次判断：

1. **现在还缺吗？** 用症状和代码符号各搜一次，覆盖开放、已关闭和已合并记录；再查最新上游代码。已有同解 PR 就补复现或测例，不另开竞争稿。较大的工作先在原 Issue 说明范围。
2. **该放在主仓库吗？** 能用现有工具描述的工作流优先写 Skill；小众技能优先 Skills Hub。新的记忆后端、第三方产品插件应独立发布，缺通用扩展点再向核心提需求。不要照搬早期集成 PR 的目录。
3. **适合公开吗？** 未披露漏洞走 [SECURITY.md](https://github.com/NousResearch/hermes-agent/blob/main/SECURITY.md) 和[私密报告](https://github.com/NousResearch/hermes-agent/security/advisories/new)。普通 Bug 也要先脱敏；`hermes debug share` 会向公开服务上传摘要，未获同意不要代跑。可先用 `hermes debug share --local` 在本地检查。

在 **Hermes 源码仓库** 执行，替换示例词；搜索不加状态限制：

```sh
repo=NousResearch/hermes-agent
term='hygiene cooldown'
gh search issues --repo "$repo" "$term"
gh search prs --repo "$repo" "$term"
git grep -n 'hygiene_failure_streak' -- gateway tests
```

## 从复现到提交

1. **固定基线。** 确认 fork 与上游的远端名称，在最新上游 `main` 记录 SHA、OS、Python、Hermes 版本和最短触发步骤。已有 Issue 就沿用；没有则按[官方入口](https://github.com/NousResearch/hermes-agent/issues/new/choose)选择 Bug、Feature 或 Setup Help。无法复现时写明来源和缺失条件，别把推测写成根因。
2. **把 Issue 翻成两条断言。** 一条是原故障，现在应该怎样；另一条是正常路径，必须保持怎样。用 `fix/描述` 或 `feat/描述` 分支。在基线上加回归测试，确认失败原因正确；只改相关实现，再跑同一用例和相邻测试。一次 PR 解决一个逻辑问题，不顺手重构。
3. **按改动选择验证。** 先读上游 [AGENTS.md](https://github.com/NousResearch/hermes-agent/blob/main/AGENTS.md) 和[开发命令](https://github.com/NousResearch/hermes-agent/blob/main/CONTRIBUTING.md#developer-commands-just)。Python 用 `just test 路径`，例如 `just test tests/gateway/test_session_hygiene.py`；JS 用 `just check-js`、`just test-js`；文档站用 `just docs-check`。再跑 `just check`，手动走一遍用户入口。确认 `just check` 使用的 `origin/main` 与上游基线一致。仅报告真实运行的平台、失败、跳过和未验证项。
4. **让 reviewer 先看结果。** 提交消息用 Conventional Commits，例如 `fix(gateway): preserve retry backoff across restarts`。对照[官方 PR 模板](https://github.com/NousResearch/hermes-agent/blob/main/.github/PULL_REQUEST_TEMPLATE.md)完成正文，列路径、测试命令、平台与边界。完整解决用 `Fixes #编号`，只覆盖一部分用 `Refs #编号` 并列剩余工作。没有关联就如实说明。
5. **跟进同一 PR。** 新提交后用最新 SHA 复测；逐条回复“具体改动 + commit + 结果”，有分歧就给反例。核对标题、正文和 CI 是否仍对应当前 diff。别人先合入等价修改时，确认还剩什么，不要重复投稿。

## 安装和使用技能

[hermes-contribute](skills/hermes-contribute/SKILL.md) 与本页共用同一份模板。把整个 `skills/hermes-contribute/` 放进当前 Hermes 配置的 `skills/` 目录；不要只复制 `SKILL.md`。以下是默认配置下的首次安装示例，在**本指南根目录**执行：

```sh
dest="${HERMES_HOME:-$HOME/.hermes}/skills"
mkdir -p "$dest" && test ! -e "$dest/hermes-contribute" && cp -R skills/hermes-contribute "$dest/"
```

若目录已存在，先检查本地改动再更新。打开新会话，明确指定技能和任务；代码模式需要切到 **Hermes 源码仓库**。其他支持目录技能的 Agent 也可直接加载该目录。

```text
使用 hermes-contribute，Issue 模式。根据下面的终端输出起草英文 Bug；缺什么就问，不上传日志。
使用 hermes-contribute，修复模式。读取指定的上游 Issue，先查重，再写回归测试和最小补丁，不推送。
使用 hermes-contribute，PR 模式。基于当前分支相对上游 main 的差异和实际测试记录起草英文 PR，不发布。
```

默认只生成草稿或本地补丁。技能不代替人工确认，也不要求把本仓库的模板安装为上游的 `.github` 表单。实际投稿始终以当时上游规则为准。
