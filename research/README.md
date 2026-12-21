# 从维护者的 Issue 反推 PR 怎么写

研究对象是 [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent) 的 `teknium1`。选择他是因为能同时观察到他大量提单、自提 PR、审查和合并他人工作的记录，不代表他是唯一维护者。以下把 **GitHub 记录、账号明确反馈、我们的建议** 分开。统计截至 2026-12-21 采集时；[上游规则快照](https://github.com/NousResearch/hermes-agent/blob/db230aed6d41b1bd3e48133980a7b491474c0bee/CONTRIBUTING.md)。

## 为什么只有四个他人投稿进入主样本？

| 筛选步骤 | 数量 | 意义 |
| --- | ---: | --- |
| `teknium1` 发起、采集时已关闭的 Issue | 401 | 不把 PR 当 Issue，不要求标题含 `[Bug]` |
| 最后一次关闭事件的 `closer` 是 PR | 175 | 另有 35 个是 commit，191 个未返回 closer；不靠提及猜配对 |
| 关闭 PR 在本仓库、已合并且 `mergedBy.login == teknium1` | 138 | 按 Issue 计，排除他人合并等情况 |
| 按 PR 编号去重 | 131 | 127 个由 `teknium1` 自提，4 个由其他账号提交 |

这是**特定关闭路径**，不是他合并的全部投稿，也不包含所有通过手工关闭、移植或后续提交解决的问题。没有所有候选投稿的分母，不能推断外部贡献的合并率，更不能据此断言他偏好自己人。定量统计只看元数据；下面是对入选他人投稿的逐条阅读和自提样本的选读。测试数字来自原 PR，不是我们重新运行的结果。

## 四个他人投稿：Issue 的哪句话变成了测试？

| 维护者提出的问题 | 他合并的 PR | 值得复用的写法 |
| --- | --- | --- |
| [#169](https://github.com/NousResearch/hermes-agent/issues/169)：委派后 CLI 用户只能等，看不见进度。 | [#186](https://github.com/NousResearch/hermes-agent/pull/186) · cutepawss：CLI 展示进度，Gateway 批量汇报，无展示通道则不启用回调。 | 展示真实输出形态，另列 **What This Does NOT Change**。注意原文同时报告 1 个既有失败却勾了全部通过；不要照抄这个勾选。 |
| [#539](https://github.com/NousResearch/hermes-agent/issues/539)：工具不可用时，怎样让替代技能出现？还提出了界面和动态刷新问题。 | [#785](https://github.com/NousResearch/hermes-agent/pull/785) · teyrebaz33：给出 frontmatter 示例、3 个文件的职责和 24 个新增测试。 | 无条件的旧技能、无参数的旧调用保持原行为；明确把视觉提示和动态重算留到以后。不必把开放问题都塞进第一版。 |
| [#86650](https://github.com/NousResearch/hermes-agent/issues/86650)：旧修复保住了截止时间，但重启会丢失退避档位。 | [#86719](https://github.com/NousResearch/hermes-agent/pull/86719) · fangliquanflq：用跨轮换稳定的 `session_key` 保存档位，恢复后清除，不在事件循环上等待数据库写入。 | 把“排除了什么”写清楚。跨进程复测，还测聊天隔离、恢复和轮换；给出 Windows 11、命令、278 passed / 2 skipped。 |
| [#86651](https://github.com/NousResearch/hermes-agent/issues/86651)：后台任务遇到 `SystemExit` 时用户收不到通知。 | [#86692](https://github.com/NousResearch/hermes-agent/pull/86692) · webtecnica：通知后仍传播退出或中断；普通异常仍通知而不传播。 | 两个文件，一个改实现，一个写回归。撤去修复时两个新用例失败，再以普通异常作对照。不要把这个特定边界上的异常处理推广到所有代码。 |

**共同点：** 四份 diff 都有测试文件，都解释了至少一条应保持不变的路径。后两个 Issue 是从同一旧问题拆出来的，分别有自己的验收条件。由此给投稿者的建议是**按可独立验证的行为拆 PR**，不是按文件数拆。样本太小，不把这个观察说成必要或充分条件。

## 他自己如何从报告写到提交？

### 先记录症状，允许根因未知

[#167925](https://github.com/NousResearch/hermes-agent/issues/167925) 只写窄窗口点击错误日志后“整个界面像放大了”，明确标注未复现、原因未知。[#168626](https://github.com/NousResearch/hermes-agent/pull/168626) 的标题已经变成 **a long log line no longer stretches the Settings page**。这里的关键是把“像缩放”变成可以测的宽度，而不是猜一个缩放 API。

在 560×600 窗口，PR 报告卡片右边缘从 2012 px 变为 514 px，还给了另一组窗口、截图和生产 CSS 的回归测试。[三个提交](https://github.com/NousResearch/hermes-agent/pull/168626/commits)先约束卡片，再处理仍然被裁掉的日志行，最后固定真实 CSS 下的行为。**写法：** Issue 写观察，PR 写已验证的机制；每个 commit 说明一个能单独解释的步骤。

### 证明数据走完了整条路径

[#165233](https://github.com/NousResearch/hermes-agent/issues/165233) 的三步复现停在看不到项目的下拉框，并列出尚待确认的解释。[#167808](https://github.com/NousResearch/hermes-agent/pull/167808) 从共享看板与各代理独立项目库的差异讲起，追到换一个代理建任务时是否仍有关联，还专门解释与已有 PR 的区别。

看 [首次复核](https://github.com/NousResearch/hermes-agent/pull/167808#issuecomment-7606670458) → [补丁说明](https://github.com/NousResearch/hermes-agent/pull/167808#issuecomment-7607360253) → [再次复核](https://github.com/NousResearch/hermes-agent/pull/167808#issuecomment-7608018835)：正常路径通了，代理改名仍会留下过期归属。回复指明提交和新增行为，再核对旧看板。**写法：** UI 显示正确只是第一步；涉及状态时，再验证一次切换、重启、删除或重命名。

### 同一根因可以解决两个 Issue，验证边界仍要写出来

[#173398](https://github.com/NousResearch/hermes-agent/issues/173398) 是恢复对话后回复重复，[#173399](https://github.com/NousResearch/hermes-agent/issues/173399) 是工具结果消失。[#173746](https://github.com/NousResearch/hermes-agent/pull/173746) 用同一套恢复逻辑处理两者，分行关联，说明存储写入没有变化。正文还说明了模拟 RPC / 历史回放不等于原生重启，以及仍可能缺失工具的条件。**写法：** 共享机制、共享验证才合并讲；不同故障要分别给判据。

在 127 个自提 PR 中，62 个标题匹配 `^fix\([^)]+\):`，43 个含 `desktop`（忽略大小写），改动文件数中位数为 5。这组数据有明显的组件偏向。上游要求 **commit message** 遵循 Conventional Commits；不要把 PR 标题前缀、截图数量或文件上限说成硬门槛。

## 维护者明确说了什么？

以下是补充证据，**不计为上述四个投稿**。账号发言可能包含自动化辅助，不猜测个人动机。

- **赞赏测试覆盖。** [#241](https://github.com/NousResearch/hermes-agent/issues/241#issuecomment-3984326916) 中，配置密钥后启用，但显式 `false` 优先。[#243 的合并留言](https://github.com/NousResearch/hermes-agent/pull/243#issuecomment-3984327130)：“clean fix with great test coverage”。[#659 的留言](https://github.com/NousResearch/hermes-agent/pull/659#issuecomment-4018801602)也点出新增 21 个测试。前者可借鉴默认值和显式关闭的对照，而非今天的插件落点。
- **功能有价值，不代表所有平台和范围都合适。** [#327 第一轮](https://github.com/NousResearch/hermes-agent/pull/327#issuecomment-4021368309)追问无音频设备等环境；[后续反馈](https://github.com/NousResearch/hermes-agent/pull/327#issuecomment-4059863143)肯定移除 Web UI 范围，仍要求补齐其他路径。[#314](https://github.com/NousResearch/hermes-agent/issues/314) 的最终关闭 PR 是 [#1299](https://github.com/NousResearch/hermes-agent/pull/1299)，不是所有提到它的 PR。
- **关闭不等于方案被否定。** [#172922](https://github.com/NousResearch/hermes-agent/pull/172922#issuecomment-7906793763) 被关闭，因为相同修复已从更早的稿件落地。反过来，[#149690](https://github.com/NousResearch/hermes-agent/pull/149690#issuecomment-7874195584) 的关闭留言明确提到提醒后没有回复或更新。开工前查重，提交后继续跟进。

## 复核数据

[逐条配对 CSV](pairs.csv) 每行是一个 Issue；同一个 PR 可以出现多次。`fix_scope` 和 `desktop` 只是标题匹配，`files` 是 GitHub 的 `changedFiles`。在本指南根目录，使用已认证的 GitHub CLI 和 jq：

```sh
gh api graphql --paginate --slurp -f query="$(cat research/closures.graphql)" > pages.json
jq -r -f research/pairs.jq pages.json > refreshed.csv
jq '[.[].data.search.nodes[]] | {issues:length, by_closer:(group_by(.timelineItems.nodes[0].closer.__typename) | map({type:.[0].timelineItems.nodes[0].closer.__typename, count:length}))}' pages.json
```

[查询](closures.graphql)限制的是创建日期；GitHub 的关闭状态、标题和链接会变，重跑不一定等于快照。[筛选](pairs.jq)只认最后一次关闭事件及真实合并者。更新时检查分页总量，超过 GitHub 搜索的 1,000 条上限就分日期段抓取、按 Issue 去重。正文引用与审查评论要点开原始链接另行核对，不由查询自动推断。

[回到指南](../README.md) · [起草 Issue](../skills/hermes-contribute/templates/issue.md) · [起草 PR](../skills/hermes-contribute/templates/pr.md)
