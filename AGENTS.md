# Dock-Switch Runbook

## 岗位分工

- **主管** 每轮在新会话中核对本仓看板、原案进展、待决事项和验收证据。核输入法切换和桌面实测。 简报标明变化、风险和原案链接。保留暂停与原承办人，历史会话仅供查证。
- **专员** 在原案授权范围办理具体任务，核实交付结果，记录证据、未验项和阻塞。共享现场由一人写入。


**交付与验收**　核实际目标和切换后的状态，区分软件请求与硬件反馈。

主管说明目标、交付物、验收场景、授权边界和原承办人，复用仍有效的证据。专员自主选择方法，遇到失败先查因、修正并复验，回报实测结果和未验项。主管对照原需求验收，只退回有具体影响的问题。保留原写入权和暂停状态。 涉及历史办公室岗位的条款按现行团队规则办理，不再向已撤销岗位派工。

## 团队项目职责

- 项目组由**主管**负责 HOW、任务分配、依赖、发布与结果闭环，**专员**承办已授权成果并提交测试、变更及真实运行证据。
- 主管收到交办、原 Issue／PR 进展或专员回件后，先读原 Issue、评论及关联 PR，核对负责人、写入者、暂停、待答和未知操作；未知操作先对账。每项实现复用或绑定唯一主 Issue 和专员，双向记录 Issue URL 与 thread ID，读回标题 `专员 #<Issue编号>｜<具体事项>`。
- **交办后立即返回。** 主管完成唯一原 Issue 写入并读回、按接收方角色完成投递并读回回执（主管用 Queue，专员用官方直投）后，立即结束本轮；不在同一回合等待 ACK、消费、开工、实施、构建、安装、发布、设备验收或最终完成，也不继续巡办、轮询、催办或处理本批其他待办。跨部门普通协商只以 Queue 入队并读回回执为完成，不等待回复。本轮未处理项留到下一次正式触发或原案事件，实际后续由原 Issue／PR、专员回件或既有正式触发续办。
- **A2A 按接收方角色分流。** 发给主管的消息一律使用 Codex Queue，省略 `--resume`，不打断主管当前回合；发给专员的消息一律使用宿主官方直投入口（`send_message_to_thread` 或 Steer／Send now），允许打断，禁止改用 Queue。跨组织正式交办只发目标组织主管，不直发目标组织专员。本组织主管对已绑定专员的首次派工、同事项续派、推进、结案和收尾均直投；A2A 必须带原 Issue 链接，并完整复述同版目标、交付物、验收、授权边界和返回要求。
- **主管—专员双写闭环。** 主管派工先写清并读回唯一 Issue 的目标、来源、授权、交付物、验收条件、责任人、唯一 writer、暂停／待答和下一动作，再直投已绑定专员；Issue 或 A2A 任一侧缺失、读回失败或内容冲突，不称正式派工。专员完成一轮、形成固定候选或需主管验收／决定时，先把结果、证据、PR／commit head、测试、未验项和 next action 回写并读回原 Issue／PR，再通过 Queue 通知主管，正文带原 Issue／PR 链接、阶段、head、证据摘要、待办／unknown 和所需动作。不得用心跳、巡检或自动提醒替代完成回件；Issue／PR 是事实正本，A2A 只负责唤醒和交接。
- 同一 checkout、安装现场和验收窗口各由唯一写入者操作。专员将候选版本、测试和实际入口验收结果写回原 Issue；主管按原需求核对证据，记录验收结论或具体未验项。
- **需要 `felixlark` 作决定时，只沿原 Issue 办理。** 在「建议与选项」写清一个问题，推荐方案固定列为 A（推荐），其余按 B／C 排列，逐项写明实际影响和答后动作；记录 `decision_key`、`fact_revision` 和 `return_to`，提供可点击选项及唯一的「确认以上选择」，也接受原 Issue 中的明确评论。主管和专员不得在 Codex 任务中发 Ask 卡、调用 `request_user_input*` 或用聊天自由文本征求业务、授权、范围、验收、返工、继续或暂停选择；只有用户本人认证挑战或平台强制且无法在 Issue 完成的操作才使用宿主即时入口。
- **项目组主管不设定时心跳。** 新建、续办、换任或恢复项目均不自动创建或启用；收到用户交办、主管 Queue 来件、原 Issue／PR 进展或专员回件时沿原案办理。
- 目标与重要取舍由 `felixlark` 同 **ChatGPT 办公室**主管（Bot）／专员议定；正式任务与跨组织公文通过 GitHub Issue／PR 流转，项目组内部在已授权范围使用 A2A。
- 共用制度以 [Cabinet/TEAM.md](https://github.com/smart-shadow/Cabinet/blob/main/TEAM.md) 为正本，版本校验见[六、制度与跨端同步](https://github.com/smart-shadow/Cabinet/blob/main/TEAM.md#六制度与跨端同步)和[12.4 制度与跨端同步](https://github.com/smart-shadow/Cabinet/blob/main/TEAM.md#124-制度与跨端同步)。本仓 `AGENTS.md` 保留当前项目专业边界和执行方法。
- 主管分派与专员直接接单都按事项从 [Cabinet 十部门入口速查](https://github.com/smart-shadow/Cabinet/blob/main/data/department-skill-catalog.md#十部门入口速查)选择部门英文名入口 Skill；工程沿 `Development → professional-engineering-baseline → 按影响面选叶 Skill`。Skill 只提供方法、边界和检查，不改变岗位、授权、审批、writer、发布、设备或验收权限；需要部门另行接办时沿目标唯一 Issue。

## A2A/1 与 Issue 正文

按全局团队操作细则 §1.4、§5.2 及 Cabinet 当前模板执行，用户简报与跨线程回件分开。

## iOS 真机测试入口

- 若本仓出现 iOS／iPadOS 真机任务，按 [Cabinet TEAM §7「iOS 真机测试入口」](https://github.com/smart-shadow/Cabinet/blob/b7cae285900c6a9c07f1cf4f7843539d0b6ba06c/TEAM.md#L291-L297)执行：真实 iPhone／iPad 的调试和验收只使用 Ghosthand Skill／CLI 的截图、设备端 OCR、点击、滑动、输入和日志能力；禁止 XCUITest、XCUIAutomation、Appium／WDA 或其他 UI Automation。
- Simulator 上的 Swift Testing、单元／集成测试和必要的语义 UI 测试可用，但只能证明 Simulator 覆盖范围，不能替代真机证据。
- Ghosthand 不可用、设备未连接或签名／配对失败时按工具故障记录阻点、影响和恢复条件，禁止回退 UI Automation。
- 真机证据至少记录 Ghosthand 版本、实际设备与 OS、构建号、目标旅程、关键截图／OCR、操作结果和未验项；只安装 Ghosthand、只收到通知或只改文档不记 `adopted`，首个适用任务完成后回写实际采用证据。

## Repo Scope

- Owner/escalation: repository maintainer for local display/window launcher behavior.
- This repo owns the installed `/Applications/dock-switch.app`, `dock-switch-cli`, Codex display placement helpers, and GoKit5 serial integration.
- It is a maintained macOS utility, not the default browser or Codex automation path.

## Canonical Commands

- Show live displays: `node bin/dock-switch-cli.js displays`
- Place by app: `node bin/dock-switch-cli.js place --app <AppName> --placement external_right_half`
- Place by pid: `node bin/dock-switch-cli.js place --pid <Pid> --placement external_right_half`
- Move by bounds: `node bin/dock-switch-cli.js move --app <AppName> --x <X> --y <Y> --w <W> --h <H>`
- Build/package/install: `yarn dist`
- Tests: `yarn test` or targeted `node --test test/<name>.test.js`

## Routine Operations

| Trigger | Command | Expected Result | Failure Recovery |
| --- | --- | --- | --- |
| Verify display labels before placement work | `node bin/dock-switch-cli.js displays` | Display labels and bounds are current | Re-map display-target logic from live labels before editing config |
| Change launcher/window behavior | `node --test test/<name>.test.js` then `yarn dist` | Tests pass and `/Applications/dock-switch.app` is replaced by the new build | Reinstall previous app bundle from backup or revert only the touched source files |
| Refresh Karabiner single-key launcher mapping | `yarn karabiner:f20` then `yarn karabiner:f20:check` | Right Command alone toggles the HUD via F20, preserving Command chords; Caps Lock passes through for system input-source switching; F3 opens the ChatGPT Chrome Web app with `side_left_fill`, F6 opens the SmartShadow main window with `side_right_fill`, and Shift stays default | Inspect `~/.config/karabiner/karabiner.json` with `jq empty` and rerun the script |
| Place Computer Use browser beside Codex | `node scripts/place-computer-use-browser.js` | `Google Chrome` moves to the right half of the focused Codex display | Focus the intended Codex window and rerun; if stale, reset the Computer Use binding |

## Troubleshooting

| Trigger | Command | Expected Result | Failure Recovery |
| --- | --- | --- | --- |
| Hotkey does not move the visible window | Exercise the actual hotkey path, then compare with `dock-switch-cli` | Hotkey and CLI choose the same app/window/display | Inspect Karabiner mapping and launcher key routing before changing window-control code |
| Display placement is wrong | `node bin/dock-switch-cli.js displays` | Bounds match the physical screen layout | Update symbolic target mapping; do not hard-code stale coordinates |
| Installed app differs from source | Inspect `/Applications/dock-switch.app/Contents/Resources/app/` | Installed files match the intended repo build | Run `yarn dist` again and read back installed files |

## Verification

- CLI checks are supplementary. Completion requires the real hotkey, launcher, or visible app behavior to work.
- After app changes, run tests, run `yarn dist`, inspect the installed app, and exercise the actual desktop path.
- For Computer Use placement changes, verify the browser window lands on the intended display/right-half live.

## Release/Deploy

- Changes go issue → branch → pull request; merge after `yarn test` passes and all review comments are resolved.
- "Ship it" means build/package/install the app, not just patch source.
- Keep README and docs aligned with the installed app behavior.

## Guardrails

- Prefer `AXUIElement`-based movement over AppleScript for normal window movement.
- Preserve reserved symbolic Codex display keys and ordinary HUD numeric fallbacks.
- Official Computer Use now targets the internal display by default; keep other standalone automation windows off the internal display unless the global guidance or current task explicitly says otherwise.

## Known State

- Use `node bin/dock-switch-cli.js displays` as the live display probe.
- Treat display labels as machine-specific runtime data; do not hard-code a maintainer's monitor names or local paths in public docs.

## Browser Automation Constraint
- Follow the global `~/.codex/AGENTS.md` browser/GUI routing. Keep only this project's URL, account, extension, fixture, viewport, and acceptance details here; do not promote Chrome or `chrome-use` to a project-wide default.
- Keep only repo-specific verification surfaces here; do not copy the full global policy block into this runbook.

## Development Workflow

- Follow the global `~/.codex/AGENTS.md` and the workspace development workflow: work in the canonical checkout with one writer and do not create new worktrees.
- Use a task branch in the canonical checkout only when the task needs one; do not create manual worktree directories.
- Put reusable build caches and DerivedData in `~/Library/Caches/<project-id>/`, runtime state, data, tool repositories and active releases in `~/Library/Application Support/<project-id>/`, logs in `~/Library/Logs/<project-id>/`, and human-facing documents in `~/Documents/<mainline>/<project>/` (do not write anything new to `~/Local`; retain transition symlinks only and delete it once empty), and one-run scratch in a directory created by `mktemp -d` under `$TMPDIR`, removed after use; pass output paths explicitly.
- Preserve existing dirty checkouts. Inspect `git status --short` before editing, and do not stash, commit, remove, migrate or clean user changes and pre-existing residue unless explicitly asked with an exact scope.
- Existing worktrees and other pre-existing noncompliant residue stay read-only unless the user explicitly requests an exact cleanup or migration scope.

## Shared Workflow For All Coding Agents

- This file is the single source of project rules for every coding agent (Codex, Claude Code, Cursor Agent). `CLAUDE.md` and `.cursor/rules/agents.mdc` only point here; do not add separate rules there.
- Never force-push.
- Issues, pull requests, commit messages and comments use neutral technical and product wording.
- Never commit credentials, tokens, private keys or webhook URLs; scan for secrets before committing.

## 限制类改动规则

1. 新增或调小任何上限、槽位、名额、闸门、门槛、退避（包括并发数、负载准入、超时退避等）时，PR 正文须单列「新增限制」一节，写明位置、默认值和依据。此类改动不得绕过 PR 直接进入 main。
2. 资源类参数默认不限、只观测；确需限制时须通过显式配置开启，不得在代码中写死最大值。外部硬限制（如外部接口限流、部署锁）须在注释中写明来源。

### Limit-change rules (English translation)

1. When adding or lowering any limit, slot count, quota, gate, threshold, or backoff (including concurrency, load admission, and timeout backoff), the PR body must include a separate “新增限制” (New limits) section stating the location, default value, and rationale. Such changes must not bypass a PR to enter main directly.
2. Resource parameters default to unlimited operation with observation only. Any necessary limit must be enabled through explicit configuration; do not hard-code maximum values. Comments must cite the source of external hard limits, such as external API rate limits or deployment locks.

## 合并前评审

已进入开发交付的事项，由原结果负责人连续完成相称检查、提交推送、开 PR、自动合并、既定环境安装／部署及真实交互验收，不再逐阶段等待人工批准。必要审查由负责人自动组织并处理实质问题，不以等待特定云评审渠道作为默认停顿点；仅在本人明确指定亲验时等待本人。测试失败或实际缺陷继续修复；任务外敏感动作和本人明确暂停仍按具体边界办理。

### Pre-merge review (English translation)

For work authorized for delivery, the result owner completes proportionate checks, commits and pushes, opens the PR, merges it, installs or deploys to the established environment, and verifies the real user workflow without another approval between stages. The owner completes any necessary review and resolves material findings; a particular cloud review provider is not a default waiting gate. Wait for personal acceptance only when the user explicitly requires it. Fix failed checks and actual defects; retain explicit pauses and authorization boundaries for unrelated sensitive actions.
