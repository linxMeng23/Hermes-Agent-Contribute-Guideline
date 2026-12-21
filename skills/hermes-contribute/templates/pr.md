# PR 模板 · 从 Issue 的验收条件写到实际 diff

标题建议：`fix({scope}): {user-visible outcome}`，新增功能改用 `feat`。标题不代替 Conventional Commits。以[上游最新模板](https://github.com/NousResearch/hermes-agent/blob/main/.github/PULL_REQUEST_TEMPLATE.md)为准；替换 `{…}`，删除注释和不适用段落。**只勾真实完成的项目。** 没跑的检查写 `Not run — reason`，不等于 N/A。

```markdown
## What does this PR do?
When {trigger}, {user} previously saw {failure}. Now {observable result}.

**Why:** {file:symbol and evidence for the cause; for features, the missing use case}.
**Approach:** {smallest change and why it fits the existing design}.
**Unchanged:** {behavior or compatibility guarantee}. Out of scope: {remaining work}.

## Related Issue
<!-- Keep one. Use a separate line per issue. -->
Fixes #{fully-resolved-issue}
Refs #{partial-or-related-issue} — {remaining gap}
No linked issue — {context}.

## Type of Change
<!-- Select one. Do not disclose unreported vulnerabilities in a public PR. -->
- [ ] Bug fix
- [ ] New feature
- [ ] Security fix cleared for public discussion
- [ ] Documentation update
- [ ] Tests
- [ ] Refactor (no behavior change)
- [ ] New skill (bundled or hub)

## Changes Made
- `{implementation path}` — {what changed and why here}.
- `{test path}` — {which failure and control this covers}.
- `{docs/config path}` — {user-facing change, if applicable}.

## How to Test
1. On {OS, runtime, base SHA}, start with {minimal setup}.
2. {Exact command or user action and where to observe the result}.
3. Repeat on {head SHA} and check {unchanged path}.

| Case | Base | This PR |
| --- | --- | --- |
| {Issue trigger} | {observed failure} | {observed result} |
| {Control or boundary} | {behavior} | {behavior} |

- Regression: `{exact command}` — {failure on base; result on head}.
- Related tests: `{exact command}` — {passed, skipped, failures}.
- `just check` — {result or reason not run}.
- Manual verification: {entry point, platform and outcome}.
- Not verified: {platforms, mocks vs live services, remaining risks}.

## Checklist
### Code
- [ ] I read the Contributing Guide.
- [ ] Commits follow Conventional Commits.
- [ ] I searched existing PRs for duplicates.
- [ ] The diff addresses one logical change.
- [ ] Relevant `just test` checks pass.
- [ ] `just check` passes.
- [ ] I added tests (required for bug fixes, encouraged for features).
- [ ] Tested on: {platform and version}.

### Documentation & Housekeeping
- [ ] Relevant docs or docstrings updated, or N/A: {reason}.
- [ ] `cli-config.yaml.example` updated for config keys, or N/A: {reason}.
- [ ] `CONTRIBUTING.md` or `AGENTS.md` updated for workflow changes, or N/A: {reason}.
- [ ] Cross-platform impact considered: {macOS, Linux, Windows/WSL2 or N/A}.
- [ ] Tool descriptions and schemas updated, or N/A: {reason}.

## For New Skills
<!-- Delete this section for non-skill PRs. -->
- [ ] Placement makes sense; a bundled skill is broadly useful.
- [ ] SKILL.md follows the current skill authoring standards.
- [ ] No new unavailable external dependencies are required.
- [ ] End-to-end skill invocation: `{command}` — {actual result}.

## Screenshots / Logs
{Redacted before/after evidence with conditions, or why the test above suffices}.
```

**示例片段（按 [#86692](https://github.com/NousResearch/hermes-agent/pull/86692) 改写）：**

> A background turn could exit without notifying the user. The gateway now sends the failure notice and still propagates `SystemExit` and `KeyboardInterrupt`. Ordinary exceptions still notify without propagating. With the fix removed, both exit-path tests fail because no notification is sent.

这个片段同时说明故障、修复、保持不变的路径和回归测试的判别力。不要把历史结果当成本次验证。
