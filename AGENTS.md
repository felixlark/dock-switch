# Dock-Switch Runbook

按[团队接单规则](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#直接交办准入与执行身份绑定)核原案、授权和暂停。独立新目标一案一名新专员，补证退修沿原案。秘书直连专员，决定与成果按原案 C1–C5 读回。跨线程按[角色矩阵](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#a2a-角色矩阵)优先原生 Queue，忙碌或未知必须排队，仅确认空闲可直接启动。

按事项查[九部门入口速查](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#项目组采用部门-skill)。工程从 Development 进入，实施前读 professional-engineering-baseline，再按需加载 GSE。各功能独立使用 Codex Worktree 和 PR，仅互斥实际冲突写入。保留在途改动，未知先对账，按授权交付并实测。

涉及 iPhone／iPad 真机时，先读[真机测试与证据](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#ios-真机测试入口)。真机操作只用 Ghosthand。发生故障时暂停受影响的操作，保留真机验收缺口。iOS UI 自动化仅限模拟器，模拟器结果单列，真机验收以真机实测为准。

本项目是 macOS 工具。

**交付与验收**　核实际目标和切换后的状态，区分软件请求与硬件反馈。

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

- Follow [TEAM section 7](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#七工程来源与风险控制). Use an isolated Codex worktree and a short branch per feature. Reconcile overlapping changes in the original PR and verify both behaviors.
- Put reusable build caches and DerivedData in `~/Library/Caches/<project-id>/`, runtime state, data, tool repositories and active releases in `~/Library/Application Support/<project-id>/`, logs in `~/Library/Logs/<project-id>/`, and human-facing documents in `~/Documents/<mainline>/<project>/` (do not write anything new to `~/Local`; retain transition symlinks only and delete it once empty), and one-run scratch in a directory created by `mktemp -d` under `$TMPDIR`, removed after use; pass output paths explicitly.
- Preserve existing dirty checkouts. Inspect `git status --short` before editing, and do not stash, commit, remove, migrate or clean user changes and pre-existing residue unless explicitly asked with an exact scope.
- Existing worktrees and other pre-existing noncompliant residue stay read-only unless the user explicitly requests an exact cleanup or migration scope.

## Shared Workflow For All Coding Agents

- This file is the single source of project rules for every coding agent (Codex, Claude Code, Cursor Agent). `CLAUDE.md` and `.cursor/rules/agents.mdc` only point here; do not add separate rules there.
- Never force-push.
- Issues, pull requests, commit messages and comments use neutral technical and product wording.
- Never commit credentials, tokens, private keys or webhook URLs; scan for secrets before committing.

## 限制类改动规则

1. 新增或调小任何上限、槽位、名额、闸门、门槛、退避（包括并发数、负载准入、超时退避等）时，PR 正文须单列「新增限制」一节，写明位置、默认值和依据。此类改动只能通过 PR 合入 main。
2. 资源类参数默认仅观测，无上限。确需限制时，必须通过显式配置启用。最大值仅从配置读取。外部接口限流、部署锁等硬限制须在注释中注明来源。

在原案授权范围内，核输入法切换和桌面实测。

向交办来源回报原案链接、阶段、候选版本、证据、待办和 unknown，读回送达结果。只有用户本人认证挑战或平台强制且无法在原案完成的操作才用即时入口。答复或写入未知时沿原号查账，保留待核状态，选择以本人真实答复为准。

SmartShadow 自然触发本组织巡检时，当轮主管按[主管巡检与上报条件](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#a40-巡检与秘书逐案接办)履职，逐项核对本根[主管巡检点](#主管巡检点)。

## 主管巡检点

### dock-switch 巡检点

SmartShadow 错峰巡检时，本组织主管按[主管巡检与上报条件](https://github.com/felixlark/smart-shadow/blob/main/TEAM.md#a40-巡检与秘书逐案接办)核对以下专项，在组织内办理、复验并回原案。

#### 专项核查

核目标设备、切换前后状态与硬件反馈。仅有软件请求时保留实机缺口，不触发切换。
