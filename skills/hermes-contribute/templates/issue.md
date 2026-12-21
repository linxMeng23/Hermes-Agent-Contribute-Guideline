# Issue 模板 · 只选一个分支

先搜索同症状 Issue、PR 和最新源码。若已有同一问题，把新增复现或反例贴到原帖。安装求助选 [Setup Help](https://github.com/NousResearch/hermes-agent/issues/new?template=setup_help.yml)，未披露漏洞走[私密报告](https://github.com/NousResearch/hermes-agent/security/advisories/new)。

在 GitHub 中按同名字段填写，标题前缀只保留一次。替换 `{…}`，删掉不适用的可选项。必填项没证据时先向报告者询问，不编造数据或代替他承诺认领。

## A. [Bug Report](https://github.com/NousResearch/hermes-agent/issues/new?template=bug_report.yml)

标题：`[Bug]: {component}: {observable failure} when {trigger}`

确认最新版是否仍有问题。Debug Report 为必填项：`hermes debug share` 会公开上传摘要，须先获同意；可用 `hermes debug share --local` 本地检查并提供脱敏输出。隐藏密钥、私聊、账号标识和私人路径，截图同样处理。

```markdown
### Bug Description
When I {action}, {symptom}. This prevents {user task}.
Reproduction status: {confirmed on version/SHA, frequency, or reported but not reproduced}.
Related reports: {links and what is different, or search terms and outcome}.

### Steps to Reproduce
1. Start with {minimal configuration and initial state}.
2. Run `{command}` or open {exact UI path}.
3. {Trigger the transition and identify where to observe the result}.

### Expected Behavior
{Observable result, including what should stay unchanged}.

### Actual Behavior
{Exact error or measured result}. With {one condition changed}, {control result}.

### Affected Component
{Select the matching form option(s)}

### Messaging Platform (if gateway-related)
{Adapter or N/A}

### Debug Report
{Approved report URL or reviewed, redacted local output}

### Operating System
{OS and version}

### Python Version
{python --version}

### Hermes Version
{hermes version and source SHA if applicable}

### Additional Logs / Traceback (optional)
{Redacted traceback, screenshot or recording}

### Root Cause Analysis (optional)
{Confirmed finding or explicitly labelled hypothesis, file:symbol and evidence}

### Proposed Fix (optional)
{Smallest change and the regression test that would prove it}

### Are you willing to submit a PR for this?
- [ ] I'd like to fix this myself and submit a PR
```

## B. [Feature Request](https://github.com/NousResearch/hermes-agent/issues/new?template=feature_request.yml)

标题：`[Feature]: {component}: let {user} achieve {outcome}`

```markdown
### Problem or Use Case
I need to {goal}. Today I have to {workaround}, which {cost or limitation}.
{Closest existing issue, PR or feature and the gap that remains}.

### Proposed Solution
When {condition}, {specific CLI, config or UI behavior}.
Acceptance: {input → visible result}. Without {opt-in}, {existing behavior}.
Out of scope: {future work}.

### Alternatives Considered
{Existing tool, skill, plugin or workaround}. It falls short because {reason}.

### Feature Type
{Select one option from the form}

### Scope
{Small, Medium or Large; affected surfaces}

### Contribution
- [ ] I'd like to implement this myself and submit a PR

### Debug Report (optional)
{Reviewed, redacted evidence if relevant}
```

**写法示例（历史问题，不要重发）：** [#167925](https://github.com/NousResearch/hermes-agent/issues/167925) → `Desktop: Settings looks zoomed in after selecting the errors log in a narrow window`。在描述中注明 `Reported via recording; not yet reproduced locally.`，而不是断言应用改了缩放比例。
