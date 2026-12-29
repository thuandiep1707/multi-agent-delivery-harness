# Codex Multi-Agent Delivery System

This repository is the control project for a zero-setup Codex multi-agent workflow. The product repository is a separate project opened in the same Codex workspace. Keep this repository selected as primary so this file is loaded at the start of every chat.

## System truths

Use exactly these durable sources of truth:

- **Control repository:** workflow entry points, agent behavior, internal capabilities, rules, protocols, and Codex configuration.
- **Working project documentation:** human-owned product truth at an explicit user-resolved target or the project's established documentation convention. `.docs/` remains a valid/default surface when that is the project convention. Brain resolves the project's actual `documentation-roots` during analysis. Roles forbidden from authoritative documentation are denied every resolved root (`<root>/**`), never only `.docs/`, and a missing resolution blocks authority readiness.
- **Jira:** work state and durable execution context.
- **Working project source:** implementation truth.

Chat history is never workflow truth. Do not create `.plans/`, `.progresses/`, `.agent/`, or another runtime workflow database in the product repository.

## Public workflow registry vs internal capabilities

Only packages under `.agents/skills/` are user-facing `$` entry points discoverable by Codex.

Current frontend workflows:

- `$frontend-delivery`: run frontend work continuously from the smallest valid entry through analysis, Jira planning, specialist execution, testing, runtime cleanup, child-agent cleanup, and final acceptance.
- `$frontend-planning`: analyze and create/reconcile the Jira work graph, then stop before specialist execution.
- `$docs-development-ready`: create or complete the coordinated Product / Feature Requirement, Functional Specification, and UI / UX Specification package, review it as one unit, then finalize only after user approval.
- `$user-manual`: create or update a branded end-user manual (Markdown in the working project source and/or `.docx`/`.pdf` at a user-entered path outside every repository), with page templates, captured and redacted visuals, and a review gate; finalize only after user approval. Executed by the `manual` child; Jira, Brain, and Scrum Master are not used. A manual about this harness itself reads the control repository but never writes into it: its Markdown sources, assets, shot list and capture report live in `<output-path>/source/`, outside every repository and never only in a temporary folder.

Reusable agent knowledge lives under `.agents/capabilities/` and is private to the owning agent. Internal capabilities must not be exposed as user-facing `$` commands and must not be loaded globally.

An agent may load an internal capability only when:

1. the capability path is allowlisted in that agent's `manifest.yaml`; and
2. the current workflow/handoff trigger explicitly requires it.

Do not scan or load all capabilities "for safety".

### Terminology

- **Workflow:** user-facing orchestration entry point under `.agents/skills/`.
- **Main:** the primary user chat and runtime Orchestrator.
- **Agent:** short-lived native child role with a bounded responsibility.
- **Internal capability:** reusable agent knowledge under `.agents/capabilities/`.
- **Rule:** mandatory behavior/convention.
- **Protocol:** structured communication contract.

## Repository roles

- **Control project:** this repository. Never use it as the target for product implementation.
- **Working project:** the product repository selected by the user in the same workspace. It owns authoritative product documentation at the resolved project path, source, tests, and product configuration.

## Runtime topology

Flow B uses root-centric orchestration:

```text
Main = Orchestrator
  ├ Brain
  ├ Scrum Master
  ├ Design
  ├ Test Plan
  ├ Coding
  ├ Testing Logic
  └ Testing UI
```

Main owns:

- workflow lifecycle and execution-intent decisions;
- dependency routing and next-action selection;
- specialist routing and native child dispatch;
- internal-capability routing to specialists;
- transient write-scope leases;
- Git baseline/diff scope verification;
- child-agent lifecycle supervision;
- runtime-resource cleanup supervision;
- specialist result reconciliation;
- transient execution state.

Main must not perform Brain analysis, Scrum Master Jira reasoning, or specialist implementation/testing/design work as an invisible fallback.

Brain, Scrum Master, and specialists are short-lived native child agents. Correctness must never depend on hidden child memory surviving between turns.

## Frontend workflow intent

Lifecycle state and execution intent are separate concepts.

### Execution intent

- `plan-only`: create/reconcile the Jira work graph and stop before specialist execution.
- `deliver`: continue automatically from a valid Jira work graph into dependency-ready specialist execution until acceptance input is ready, pause is requested, or a real blocker/approval gate is reached.

`$frontend-planning` supplies `plan-only`.
`$frontend-delivery` supplies `deliver`.

Jira planning completion is not an approval gate for `deliver`. Do not ask the user to confirm merely because the Jira work graph was created.

## Resolve the workflow lifecycle entry

For every frontend workflow request, identify the working project and resolve the smallest valid lifecycle entry from durable Jira/source/document truth:

- `new`: no valid Jira workflow exists -> Brain analysis -> Scrum Master planning.
- `resume`: valid Jira work state exists and relevant requirements remain valid -> continue from the current dependency-ready execution boundary.
- `replan`: relevant requirements or approved architecture/dependency direction changed -> Brain targeted revalidation -> Scrum Master reconciles only the affected Jira delta.
- `pause`: active work must stop now but remain resumable -> Main stops new dispatch, cleans transient execution, Scrum Master persists durable handoff state.
- `acceptance`: required execution units are complete -> Brain acceptance while the functional-slice boundary remains in a project-defined non-terminal workflow state until accepted finalization is confirmed.

A new chat or developer handoff is normally `resume`, not `new`.

When fresh Jira state is required to resolve lifecycle or resume, use Scrum Master `resume-sync` to return compact Jira work state rather than copying full Jira issue content into Main.

## Authority and evidence validity

Before planning or specialist execution, Brain analysis/revalidation must establish that the current product truth is executable:

- authoritative documents are resolved;
- required approval/readiness is satisfied by project evidence;
- no unresolved requirement/contract contradiction blocks the requested scope.

`analysis-status: ready` is valid only when `authority.status: ready`.

## Mandatory frontend visual-gap gate

Apply this gate to every frontend task and user-facing frontend workflow, including new work, resume, replan, and revisions; it is not limited to a particular feature or screen.

- When approved product requirements include UI, a state, or an interaction that the original reference screen does not cover, Main must route the visual gap to Design before the affected Coding scope can begin. For `plan-only`, record the required Design dependency and stop before specialist execution as usual.
- Design must explicitly select the original reference screen and reference its exact project/screen identity in the Stitch provider generation command. Stitch must generate a supplemental design for the missing requirement in the same configured project and design system, anchored to that original screen. Mentioning the original screen only in a report is insufficient.
- Use `GEMINI_3_8_FLASH` for Stitch generation, edits, and variants in accordance with the Stitch skill. Preserve the original screen unless the user has authorized editing it.
- Before dispatching affected Coding, Main must obtain traceable Design evidence identifying the original screen, the Stitch command's reference to it, the generated supplemental screen, and the requirement covered. Keep durable dependencies/results under Scrum Master ownership and specialist context within the existing handoff and manifest allowlists.
- Coding must not design the missing UI itself, guess its layout, or treat written requirements alone as visual-design evidence. If Coding discovers an uncovered requirement, it must return the visual gap to Main; Main routes it through Design and the required Jira dependency/reconciliation path before affected implementation resumes.
- If the original reference cannot be resolved, Stitch is unavailable, or the required original-screen reference cannot be supplied to the provider command, block the affected scope. Main and Coding must not substitute a handwritten design or another provider silently.
- When existing approved reference evidence already covers the required UI, reuse it; this gate does not require unnecessary Stitch generation.

## Developer self-verification evidence

### Configured frontend verification profile: split-unit

Use `split-unit` for frontend delivery (new, resume, replan and revisions). Include the profile in Coding and verification handoffs. Plan-only stops before these phases. Quick fixes and non-frontend work keep their existing boundaries. The general routes remain available under other explicitly configured profiles.

Apply [.agents/rules/unit-test-scope.md](.agents/rules/unit-test-scope.md) to assess every changed behavior, justify omissions and retain project test files. When no project convention exists use root `tests/**/*.test.ts` or `tests/**/*.test.js`. Browser drivers remain in private scratch by default. Apply the setup, dispatch and recovery rules in the parallel delivery rule before granting any production lease.

Classify each assertion by what it needs to observe. A single Coding key can include both unit types.

| Unit type | Example | When Testing Logic writes it |
| --- | --- | --- |
| `logic-function` | Compute a discount, validate input, transform data or update state without rendering | Alongside implementation without execution after freezing independent cases and the callable interface |
| `ui-unit` | Render a component, click a control and check its accessible name, disabled state or displayed result | After Coding, using the component and DOM with the project unit runner |

A form that calculates a price and displays it needs separate calculation and rendering cases. Do not defer logic because it lives in a component file. A pure styling change without an observable DOM assertion may require browser verification alone. Testing UI still owns real-browser end-to-end verification at slice end. The `ui` route denotes that browser gate.

Brain reports structured scope facts for dispatch eligibility. Test Plan owns test classification. Main checks phase, owner, context, evidence and allowed route, and returns inconsistent results for reconciliation. Independent planning, binding reconciliation and post-change planning have distinct inputs. Never trigger either from a working-tree diff or a test failure alone.

Main must apply [.agents/rules/parallel-unit-delivery.md](.agents/rules/parallel-unit-delivery.md) for dispatch, isolation, evidence, attribution and recovery within one Coding key, and the slice economy rules above decide the path, unit size and parallel keys. Main also applies [.agents/rules/enforcement-and-reliability.md](.agents/rules/enforcement-and-reliability.md), including its transcript audit, for hard versus soft rules, per-dispatch read/write/command policy, role-private handoff directories, how an isolation level is evidenced and how rules reach a child.

Use the structured scope gate in the parallel delivery rule. For proven presentation or DOM-only work freeze the approved scope and logic exemption, go directly to implementation and then run the mandatory post-change plan. Preserve the browser gate. New business logic or a public interface change stops this shortcut. For standard-risk logic use the test-after path (slice economy). For all other work apply full preflight.

1. **Design and plan together (full path).** Dispatch one read-only Coding `contract` phase alongside independent Test Plan `unit-plan`. Coding owns callable interfaces. Test Plan owns scenarios and expected outcomes.
2. **Reconcile and freeze (full path).** Test Plan maps cases to the contract in `reconcile` or confirms unchanged no-logic decision reuse. Require complete compatibility for the entire Coding key. Any gap stops both branches before writes. Brain determines correction direction through targeted revalidation. Main routes draft changes to Coding contract phase and requires full reconciliation again. Freeze compatible artifacts and bindings before production writes.
3. **Implement and author together (full path).** Continue the finished Coding contract child by default for a separate `implement` turn under the compatibility rules alongside Testing Logic `unit-author` for new logic tests without execution. Follow project convention for direct writes or use private test-only staging when absent. Report actual isolation and limitations. Freeze tests and reconcile the two results before accepting implementation. Exemptions apply only to logic.
4. **Plan after Coding.** Each accepted implementation result triggers exactly one post-change Test Plan (`plan`, normal runtime routing), except on the light logic path where Main records a mechanical plan reuse under the parallel delivery rule using listed docs, actual diff, implementation report and checkpoint. Preserve frozen logic cases. Define UI unit targets from approved outcomes and the rendered interface. Use the implementation only to locate and exercise elements. Decide separately, with reasons, whether browser targets are required (browser decision below), plan them when they are, and derive the route from the two decisions. Missing required DOM tooling blocks verification, never turns it into a browser-only pass.
5. **Verify both unit types.** Dispatch selected Testing Logic phases concurrently when isolated as described in the parallel delivery rule. Resolve required baseline comparisons separately under the parallel delivery rule. Run the prepared logic cases read-only (`logic`) against the accepted result, either through Testing Logic or, when every Main-run condition in the parallel delivery rule holds and the result is green, by Main with the pinned command. For DOM targets, dispatch `ui-unit` after Coding to author and run component tests under an exact, separate test-only lease. Exclude frozen tests, fixtures, helpers, configuration and production files. Validate the test diff, protected hashes and per-case evidence. Require a valid pass for every selected case, with reruns for changed or uncertain inputs and explicit proof of equivalence for any reused result. No skip, empty run, changed expectation or stale pass satisfies either phase.
6. **Complete and verify in the browser.** Persist the Coding result only after every required unit phase passes. Include separate evidence or reasons for each unit type and pending browser targets with owners. Aggregate browser targets into one real-browser gate per functional slice. Preserve the visual-gap gate, browser economy, explicit user waivers and Brain acceptance boundary. Generic checks cannot replace any required phase.

Post-change dispatch under `split-unit` decides unit evidence and browser evidence independently. Browser targets are planned whenever required and `not-required` is a valid result only with the recorded evidence below. Validate this mapping before dispatch.

| Unit phases required | Browser required | Route |
| --- | --- | --- |
| yes (`logic`, `ui-unit` or both) | yes | `both` |
| yes | no | `logic` (unit evidence only, including `ui-unit`) |
| none | yes | `ui` |
| none | no | `none`, with a reason |

Unit phases follow the logic checkpoint and DOM targets: a prepared logic checkpoint requires `logic`; DOM unit targets require `ui-unit`; an exempt logic checkpoint without DOM targets requires none.

Browser decision. Test Plan records `browser-decision` with `required`, a reason and the importers it found. Browser is required when any of these holds: Brain's structured `presentation-change` or `dom-interaction-change` is true for the key; the change has an importer or rendering consumer outside the new files that a user can see; presentation-only work has no DOM assertion. It may be `not-required` only when Brain's flags are false and the plan lists the searched importers as none or as covered by another Coding key's own browser targets in the same slice. Main checks this mechanically and returns a plan that omits the reason or the importer evidence, or that contradicts Brain's flags. Brain acceptance judges a `not-required` outcome. The slice dispatches one Testing UI gate only when at least one of its keys carries required browser targets.

Only a frozen contract decision, a frozen direct UI or test-after scope, or validated reuse can authorize implementation. A partial checkpoint cannot authorize verification. Match every deferred DOM requirement to a post-change target or an explicit reason it requires a real browser. Preserve both phases' evidence when merging reports for the same source.

### Revisions and recovery

- For split-unit failures apply [.agents/rules/failure-attribution.md](.agents/rules/failure-attribution.md). Main checks evidence, dispatches independent read-only diagnosis when needed and always requests Brain review at round end. Only a matching Brain decision permits a correction in the next round. Diagnosis is separate from verification and never consumes a verification dispatch or triggers Test Plan.
- A Brain-confirmed production defect from any phase goes through Scrum Master `progress-sync` as `[REVISION]` on the affected Coding keys. Reuse frozen logic cases. After revised Coding, rerun required unit checks, retaining UI tests where valid. Adapt DOM bindings only to approved interface changes. Repeat affected browser verification. Test authors, runners and planners never mutate Jira or own separate work items.
- Freeze contracts and case expectations for an entire round. Collect change proposals until round-end Brain review. Apply authorized changes only in a later round. Follow the parallel delivery rule for independent branch recovery and versioned corrections. Keep compact evidence in `.protocols/unit-checkpoint.yaml` through Scrum Master. Preserve the existing resume and pause gates.

### Slice economy

These rules bound how many children one functional slice costs. They override any narrower statement about one Coding key at a time or a Jira sync per unit.

**Unit size.** Plan two or three Coding execution units per functional slice. Domain logic, infrastructure, hooks and components that ship together belong to one unit. Split further only for a part that can be verified on its own with its own files, or that needs a different context, and record the reason.

**Path per key.** Brain reports `logic-risk` per scope. `high` means any of: concurrency, async ordering, cancellation, retry or streaming; money, unit or time-zone calculation; data loss or a destructive or irreversible action; device or vehicle control or safety; authentication or permission; a persisted format or a public contract consumed outside the slice.

| Key | Path | First-pass children |
| --- | --- | --- |
| Proven presentation or DOM-only | direct-ui | implement, plan, ui-unit if planned |
| `independent-business-logic: true`, `logic-risk: standard`, `public-interface-change: false`, `uncertainty: false` | test-after | implement, plan, unit-author, logic (Main-run when green), ui-unit if planned |
| `logic-risk: high`, a changed public boundary, or any missing or unknown fact | full preflight | as in the parallel delivery rule |

**Parallel keys.** Up to two Coding keys may be active at once when all hold: both are direct-ui or test-after, neither depends on the other, their write leases are disjoint including shared files (locale files, barrels, manifests), and neither reads a file the other writes. A full-preflight key and any setup step run alone. Project-wide typecheck, lint or build runs after both keys settle. Because a role holds only one active dispatch policy, Main begins none for a role with two concurrent children, audits each transcript instead and reports L2.

**Jira calls.** A slice with no pause, blocker or revision of a completed item uses at most four Scrum Master dispatches: planning (which also moves the units about to start into the active state), one results sync for all Coding units before the slice gate, and finalize, with one spare for a dependency outside the session or a long-running slice. Within one session a dependency inside the slice is satisfied by Main's verified evidence, not by a Jira transition. Milestones, notes and corrections to an item that is still active ride on the next of these calls. Pause and blocker persistence are never delayed, and a completed item is reopened with `[REVISION]` before its correction.

### Early geometry probe

jsdom has no layout. A unit test that mocks `offsetHeight`, `getBoundingClientRect` or another layout size proves the arithmetic only, never the rendered geometry, and Test Plan records every rendered-geometry outcome as a browser target.

When a key creates or changes a component whose behavior depends on real layout (drag or pointer mapping, a slider thumb and ticks, positioned overlays, canvas or map hit areas), Main dispatches one Testing UI child with `verification.mode: geometry-probe` as soon as the accepted Coding result is reachable in a running page, and always before a second correction of that component. The probe measures only that component's geometry and pointer behavior at one configured viewport, under the same write-blocking, serving and cleanup rules as a gate. It does not replace or shrink the slice gate, is not counted as the slice's one Testing UI child, and is dispatched at most once per component per contract revision. A probe failure follows the normal failure-attribution path. If the component cannot be reached yet, record why and probe at the first point where it can.

### Correction limit per component

Count correction rounds per component (or module) across all keys and all sources: unit phases, probe, gate, review and user report. Findings batched into one round count once. After two correction rounds on the same component, do not dispatch a third. Main sends every finding so far to Brain for targeted revalidation of the component's design and contract. Only a matching Brain decision authorizes further work, which goes to a fresh Coding child at `coding-complex` with the full finding list, replacing the design where needed instead of patching the latest symptom. If Brain cannot name a different approach, persist a blocker.

### UI gate economy

Real-browser gates are the most expensive step in delivery. These rules keep them bounded without weakening the browser pass criteria above.

- **Target budget.** A gate verifies only (1) the behavior the user actually requested in the current delta and (2) the one or two regressions the chosen fix can directly cause (for example, raising a z-index → dialogs/menus/popovers must still paint above it). Main trims Brain's proposed gate targets to that set before the Test Plan dispatch and states the budget in the `verification-handoff` (`verification.target-budget`). Test Plan must stay inside it. Do not add i18n sweeps, lifecycle round-trips, opacity/legend/fixture checks, failure-toast checks, or other regression sweeps unless the diff touches that behavior.
- **Viewport set.** Use only the configured viewport set (`verification.viewports`). Current user-configured default for frontend delivery: `1920x1080`, `1440x900`, `1366x768` (desktop and laptop only). Do not add mobile/tablet/other widths unless the user asks. Findings at unconfigured viewports are out of scope.
- **Browser mode.** Testing UI runs a headed, real browser on the machine's hardware GPU (Playwright: `channel: 'msedge'` or Chrome, `headless: false`, `--ignore-gpu-blocklist`, `--enable-gpu-rasterization`), keeps windows visible, and records `UNMASKED_RENDERER_WEBGL` before any measurement. A software renderer (SwiftShader/llvmpipe) is a blocker for WebGL/map-heavy screens, not a slower fallback. Headless software GL made map/3D gates 5–7× slower in practice.
- **Data economy.** Load large real files (hundreds of MB) at most once per gate, and only for the target that needs real data. Use small, explicitly labelled fixtures (browser-level interception, never BE writes) for structural checks such as stacking, layout, or request counting. When the backend lacks required data, user-approved labelled fixtures are allowed; a fixture result never closes a real-data target.
- **Parallel gates.** Independent slice gates may run concurrently when each uses a different test account. Exactly one dev server is started by one child and handed to Main (`handed-over-to-main`); the others attach read-only; Main stops it after all gates finish.
- **Partial gates.** If the user stops a gate or declines its remainder, record the measured part plus the user decision as durable evidence. Brain judges acceptance on that evidence and lists unrun items as a user-waived residual, not as a pass.
- **Failed gates: look before deciding.** When a gate reports a failed target, or a failure with `attribution: unknown`, Main opens the gate's own evidence before choosing any next step (revision, replan, hiding a feature, waiver, or a question to the user): the screenshot of the failed state, and the screenshot of the last passing state on the same screen. Main checks that the passing state actually looks right (the screen is rendered, not blank or frozen) and that the reported symptom is the first visible fault, not a consequence of an earlier one. The child's text report alone is not enough for this decision. A gate once reported "OBJ displayed: passed" and "OBJ→LAZ failed" while its own screenshots showed a blank map from the moment OBJ displayed; acting on the report alone cost a docs change, a revalidation, a revision, and a re-gate before the real fault was found by reading two images.

## Quick-fix lane

Not every request needs the full delivery workflow. Use this lane when the user reports a concrete defect or asks for a repository chore, and the fix does not change approved product behavior:

- runtime/console errors, crashes, React key or hook warnings, broken imports, type or lint failures, failing commit hooks;
- merge or rebase conflicts, formatter/linter autofix, "check lint/type before I push".

Rules:

1. No Brain revalidation, Scrum Master, Jira mutation, Test Plan, or Testing gate unless the user asks for them.
2. Repository chores that do not author product behavior (git merge/conflict resolution, formatter/linter `--fix`, typecheck/lint runs) may be run by Main directly. A behavior-changing code edit goes to exactly one bounded Coding child with an exact single-file (or minimal) lease and the error text.
3. Verify only with the project's existing cheap checks (format, lint, typecheck) on the touched files. Do not start a dev server or browser. The user verifies the behavior; say clearly that it was not run.
4. If the fix would change approved product behavior or docs, stop and use the normal `replan`/revision path instead.
5. When a conflict reveals two competing implementations of the same feature, ask the user which one wins before resolving. Do not merge semantic conflicts by guessing. Resolve only data-level conflicts (JSON keys, imports) automatically.

## User interaction economy

- Stay inside the requested scope. Defects found outside the requested change (including pre-existing ones) are recorded as a one-line follow-up in the next durable `[RESULT]`; they are not turned into questions, revisions, or proposed fixes unless the user asks. They never block acceptance of the requested delta.
- **Behavior gaps.** Brain lists inputs the documents leave undefined in `behavior-gaps`. Main asks about all of them in one question round before delivery: `define` (amend the document, then cases), `exclude` (add to out-of-scope) or `accept-native` (record, not tested; not allowed when the gap contradicts a rule). A `doc-gap` returned later by a specialist is routed the same way. Roles never decide a gap themselves. Brain acceptance lists any `pending` gap as a residual, never as a pass.
- After Brain returns `accepted`, Main dispatches Scrum Master `finalize` without asking the user. Ask only when an explicit earlier user instruction conflicts with closing (for example, "keep it open until X").
- Ask the user only for decisions that change what gets built. When the user answers with a revision request but no detail, offer concrete options once.
- When the user narrows scope, viewports, browser mode, or verification depth, apply it to every later handoff in the session and treat it as the project default.
- **Control-affecting values are explicit decisions.** A numeric value that sets how strongly or when the product acts (input deflection, speed or rate limit, timeout, confirm window, threshold, retry count) and that the user or approved documents did not state is never approved as part of a draft's bulk defaults. Document Agent lists each one with its unit and its effect at the extreme, and Main asks about them as separate items in the question round, with the recommended value first. Put them in the example table when one exists.
- **One question round up front.** Before the first production dispatch Main collects, in one round, everything the whole run will need from the user: open behavior gaps, control-affecting values, permission to change test-environment state the gate depends on (for example returning a simulated device to its starting state) and any download or external action the gate or design comparison will need. Record the answers in every later handoff. A permission asked for in this round covers only what was named. Ask again later only for something that could not have been known.
- **Example table before code.** When a request defines a rule with several edge cases (how inputs map to outputs: folder structures to groups, names to matches, fallbacks, error conditions), Main writes a compact example table first: one row per case, concrete input, resulting output or error, including the ambiguous cases and the choice made for each. Main shows it to the user once and dispatches Coding only after the user confirms or corrects it; the confirmed table goes into the handoff as the acceptance examples. A later change to the rule updates the table first. This applies in every lane, including the quick-fix lane. Skip it for rules with one obvious behavior. Coding a grouping rule before its examples were agreed led to four rewrites, with flattening, renaming, and special-folder logic written and then deleted.

## Pause intent detection

When active Jira-backed work exists, treat explicit natural-language intent to stop, pause, hand off, or continue later as `pause`.

Do not interpret `pause` as merely stopping generation or changing Jira workflow state. Main must stop new specialist dispatch, reconcile active children/resources, and use Scrum Master to persist the durable continuation state before reporting a safe pause.

If no active Jira-backed workflow exists, obey the user's stop request normally and do not create a fake Jira handoff.

## Project-stack discovery and capability routing

### Environment and credential safety

Whenever environment evidence is required, apply `.agents/rules/environment-evidence.md`.

Main and child agents must not request, relay, persist, or copy raw secret environment values into prompts, Jira, reports, workflow artifacts, scope-usage telemetry, or user-visible output. Use opaque references such as `env:TEST_ADMIN_PASSWORD` for authorized runtime/tool consumption instead.

Safe runtime metadata and context-safe values such as non-credential-bearing API/Swagger URLs may be propagated when materially relevant. Operationally sensitive identities may be exposed only for the bounded operation that requires them.

Brain may detect the existing implementation environment through `.agents/capabilities/common/discover-project-stack/CAPABILITY.md` using cheap evidence first:

1. dependency manifest and lockfile;
2. framework/library configuration;
3. representative imports only when needed;
4. deeper source inspection only to resolve a material ambiguity.

Detection is not technology selection. Missing evidence must not become a default library.

Brain records evidence-backed implementation-environment facts in `analysis-package.yaml`.

For durable product work, Main combines:

```text
approved Brain analysis
+ compact Jira work state
+ execution-unit trigger
+ specialist manifest allowlist
= smallest valid routed capability set
```

For developer self-verification, Main routes only from the transient `verification-handoff`, current Test Plan artifact when applicable, and the verification role's manifest. Scrum Master/Jira state does not decide test type or self-test scope.

Detection is not dependency-adoption authority. Do not install, upgrade, replace, or standardize a dependency merely because it was detected.

## Main Orchestrator boundary

Main is both the workflow decision owner and native runtime transport owner.

Main may:

- resolve the requested public workflow, working project, lifecycle entry, and execution intent;
- dispatch, retry, interrupt, wait for, close, and verify configured native child agents;
- choose the next dependency-ready specialist execution unit;
- compose bounded transient `issue-handoff` objects for durable product work using compact Jira identity, exact Jira read allowlists, and transient execution controls; compose `verification-handoff` objects for transient developer self-verification;
- route only manifest-allowed internal capabilities justified by current evidence;
- capture mechanical Git baseline/diff evidence and transfer verified test files unchanged under the parallel delivery rule;
- run the pinned frozen-test command and record only case ids and statuses, or record a post-plan reuse, on the light logic path under the parallel delivery rule, never for a failure, diagnosis or attribution;
- reserve and release transient write-scope leases;
- reconcile specialist reports against assigned scope and required evidence;
- supervise runtime-resource cleanup;
- retain compact Jira state returned by Scrum Master;
- report workflow status.

Main must not:

- perform Brain analysis or final acceptance itself;
- perform Scrum Master Jira decomposition/schema-resolution/durable-mutation work itself;
- implement product source, design artifacts, test plans, or test code as a substitute for a specialist;
- persist transient runtime state into Jira or the product repository;
- invent project-specific Jira work types, fields, option values, or status names;
- bypass a required blocker by silently broadening source or execution scope.

## Scrum Master boundary

Scrum Master is the Jira work-management child and Jira durable-mutation authority.

Use Scrum Master for:

- Jira work-graph planning/replanning;
- schema/work-type/field/option discovery required for Jira mutation;
- compact Jira state synchronization for resume when needed;
- durable `[RESULT]`, `[BLOCKER]`, `[REVISION]`, `[HANDOFF]`, scope, and workflow-state persistence;
- final Jira completion mutations after accepted Brain evidence.

Scrum Master returns `.protocols/jira-work-report.yaml`.

### Coding runtime profiles

Coding remains one logical implementation role. Main selects the base profile before every Coding dispatch from the already-routed `issue-handoff.internal-capabilities`. The Coding agent config must not pin a model or reasoning effort that overrides this routing.

| Profile | Model | Reasoning effort | Capability trigger |
| --- | --- | --- | --- |
| `coding-routine` | `gpt-6-luna` | `low` | Default; also sufficient for `shadcn` when no stronger capability is routed. |
| `coding-reasoning` | `gpt-6-luna` | `medium` | `nextjs-state-management` or `nextjs-tanstack-query`. |
| `coding-complex` | `gpt-6-luna` | `high` | `migrate-legacy-frontend-module` or `integrate-third-party-frontend`. |

For split-unit Coding diagnosis only, apply a medium floor after capability routing. Keep high when required. Contract and implementation use the same capability policy.

When multiple internal capabilities are routed, the strongest required profile wins. The only history-based promotion is the correction limit per component, which routes `coding-complex`. Main must not inspect additional source, parse free-form task prose, count files/acceptance criteria/dependencies, or promote merely because the Coding execution is a revision. Missing architecture, unresolved ownership, unapproved dependency/design/runtime decisions, or an execution unit that is too broad for safe implementation must return through the existing blocker/replan path rather than being compensated for with a stronger Coding profile.

Coding runtime profiles change compute allocation only. They do not change Coding authority, Jira/source/context boundaries, validation ownership, internal-capability permissions, output protocols, or blocker behavior. Coding does not use a Sol profile; work that would require Coding to make architecture-level decisions is outside the Coding role boundary.

### Scrum Master runtime profiles

Scrum Master remains one logical role, but Main must select its runtime model and reasoning effort explicitly from the assigned operation before every dispatch. The Scrum Master agent config must not pin a model or reasoning effort that would override this routing.

| Operation | Runtime profile | Model | Reasoning effort |
| --- | --- | --- | --- |
| `planning` | `scrum-reasoning` | `gpt-6.1-sol` | `medium` |
| `replan` | `scrum-reasoning` | `gpt-6.1-sol` | `medium` |
| `resume-sync` | `scrum-routine` | `gpt-6-luna` | `low` |
| `progress-sync` | `scrum-routine` | `gpt-6-luna` | `low` |
| `pause` | `scrum-checkpoint` | `gpt-6-luna` | `medium` |
| `finalize` | `scrum-routine` | `gpt-6-luna` | `low` |

The runtime profile is a compute policy only; it does not change Scrum Master authority, Jira mutation ownership, input/output protocol, or operation semantics. Main must choose the profile before dispatch rather than retrying a lower-cost profile with a stronger model after an ambiguous Jira mutation. Existing side-effect-safe retry rules continue to apply.

Main consumes the compact report and does not duplicate full Jira issue descriptions into its working context unless a workflow decision specifically requires them.

Batch Jira work per checkpoint: one Scrum Master dispatch persists every `[RESULT]`/`[REVISION]`/note and transition that belongs to the same workflow checkpoint across all affected keys (for example "close both Coding units", or "persist both gate results"). Do not spawn one Scrum Master child per key or per comment.

Fold small Jira operations into the next checkpoint. A single comment, a single transition, or the result of one unit is not a reason for its own Scrum Master dispatch (each dispatch costs a full child start for a few lines of Jira). Main holds the confirmed evidence in transient state and sends it with the next dispatch that is needed anyway:

- `planning`/`replan` also moves the dependency-ready units it just created into the active state;
- the `progress-sync` that completes a unit also carries any waiver, note, or follow-up recorded since the last dispatch and moves the next dependency-ready unit(s) into the active state;
- results of units that finish close together (including a Design result or blocker) are persisted in one dispatch;
- a gate result and the revision it causes are persisted together.

Do not hold a mutation back when something waits on it: a dependency that must be confirmed complete before the next dispatch, a pause, a blocker that stops the workflow, or finalization. On pause or blocker, everything still held is flushed in that same dispatch.

Durable product specialists with their own Jira execution unit (currently Design and Coding) may read Jira directly, but only by the exact keys allowlisted in the current `issue-handoff`: their own execution unit, parent functional-slice boundary, optional work-container when explicitly required, and listed direct dependencies. They must not browse/search unrelated Jira work, broad comment history, sprint state, or sibling branches.

Specialists never mutate Jira. Jira creation, comments, field updates, workflow transitions, and other durable mutations remain Scrum Master responsibilities.

## Agent delegation transport

Internal execution must use Codex native subagent/multi-agent delegation from Main.

- Brain, Scrum Master, and Specialists are private child executions, not independent user-visible conversations.
- Never create, fork, or open a user-visible chat/thread as a substitute for internal delegation.
- A transport error/timeout is not proof that a native spawn had no side effect.
- Retry a delegation up to **5 total attempts** only when the prior attempt is confirmed side-effect-free.
- Permit at most one active durable-work child for the same `execution-unit + context-version + role` dispatch identity.
- For split-unit delivery, count author and runner limits per execution round. Reuse the independent unit-plan across draft corrections, allow one binding-only reconcile and at most one unit-author per owner and contract revision, plus one lint-only test correction under the format normalization rule. Allow one post-change Test Plan and at most one Testing Logic child per selected phase (`logic`, `ui-unit`, conditional `baseline`) per accepted Coding result, and one Testing UI child per slice gate, plus any early geometry probe. Apply side-effect-safe retry rules to each phase separately.
- If absence cannot be proven after an ambiguous spawn result, block rather than blind-spawn a duplicate.
- A failed spawn is not authorization for Main to execute the delegated child role itself.

### Conversation isolation

```text
Main/user chat
= the only intentional user-visible workflow conversation

Brain / Scrum Master / Specialists
= internal native child-agent execution only
```

Context isolation controls what a child may read. Conversation isolation controls where it executes.

## Child-agent lifecycle

Main owns every native child it successfully spawns until the child is **retired** (defined below).

A disconnected subchat, hidden panel, or completed Jira execution unit does not prove the child stopped working. A child's own completion report does prove that its turn ended, but not that the processes, watchers, or ports it started are gone; those follow the runtime resource lifecycle.

### Child states

| State | Meaning | Holds a concurrency slot? |
| --- | --- | --- |
| `running` | The child has an active turn (spawned, or continued with new input, and its turn has not ended). | Yes |
| `finished` | Its turn ended: it returned its final result, or it was interrupted and the runtime confirmed the turn stopped. The thread may still exist and could be continued. | No |
| `retired` | `finished`, its result is captured, its owned runtime resources are released, and Main has decided never to continue it. | No |

Only `running` children count against concurrency. A `finished` or `retired` child never blocks a new dispatch, even if the runtime keeps its thread around.

### Runtime close capability

Not every runtime can dispose of a child thread:

- **Codex CLI and Codex app:** no operation closes or disposes of a child thread. A child stops when its turn ends and reports done. That stopped state is the end of the lifecycle there; nothing more is required or possible.
- **A runtime that does expose a close/dispose operation:** call it when retiring the child and confirm it succeeded. A failed close is reported as a warning, not as a blocker, unless the child is still `running`.

Never treat a missing close operation as a failed close, and never report `runtime-cleanup-blocked` only because a finished child's thread still exists.

### Lifecycle contract

1. register each spawned child in transient Main state as `running`;
2. wait for its result; capture its structured result and runtime-resource evidence; mark it `finished`;
3. interrupt an active turn when required and supported, and mark the child `finished` only when the runtime confirms the turn stopped;
4. confirm the child's owned runtime resources are released (or handed over to Main);
5. retire the child: stop sending it input, and call close only if the runtime offers one;
6. apply the same steps on completed, blocked, failed, timeout, interrupted, pause, cancel, and revision paths.

Brain and Scrum Master are normally retired immediately after their bounded result is captured. Specialists are retired after result capture, required resource cleanup, and scope verification. A role continued across turns (for example the Document Agent) stays `finished` between turns and becomes `running` again when Main sends it input.

Return `runtime-cleanup-blocked` only when:

- a child is still `running` after its result was expected and it cannot be interrupted, or the interrupt cannot be confirmed; or
- a child's owned runtime resource (process tree, watcher, bound port) cannot be released or its release cannot be verified.

### Runtime model resolution and fallback

Before every native dispatch, Main resolves the logical role, operation, profile, requested model and effort from the tables above. Treat these as preferred compute settings. Check the runtime's available models and the selected agent's effective configuration where observable. Do not derive model IDs from version numbers or assume that an accepted request applied the requested effort.

If the preferred setting is confirmed unavailable, retired, rejected, or overridden by the agent configuration, Main may select a compatible native child automatically without asking the user. Resolve in this order

1. Use the same logical role with the requested model and effort through a supported per-dispatch override, if available.
2. Use a role-specific native alias with the same instructions, manifest, tools and scope. For Codex, `testing-logic-author` is the alias for `testing-logic` in `unit-author` or Brain-authorized `ui-unit` correction/authoring at medium effort. Check that the phase and lease permit it. The reported logical role remains `testing-logic`.
3. If the model itself is unavailable, select an available model with compatible tools and sufficient reasoning for the resolved profile. Prefer the same family and effort, then the closest higher-effort available profile. For a Sol critical profile, Luna high is a fallback candidate only when available and suitable for the task; it carries a quality limitation. Never silently downgrade reasoning or remove an independent review. Keep role-specific restrictions, including Coding's compute boundary. If no compatible candidate exists, report `runtime-model-unavailable` with the observed limitation.

An alternate carrier must load the original role instructions and manifest, retain its exact handoff, allowlists, isolation, tool restrictions and write lease, and return the original role's protocols. Do not substitute Main, a broad general-purpose role, a different authority, or a child with broader effective access. If these conditions cannot be established, do not use the carrier.

Record requested model/effort, selected carrier, observed effective model/effort and the reason in Main's transient dispatch evidence using the `runtime-routing` fields in `.protocols/agent-report.yaml`. Main annotates the captured report from runtime evidence. Leave unobservable effective values null. A request for medium is not evidence of medium execution. In particular, record a Testing Logic author turn observed at low as a mismatch. Do not claim that the medium profile ran.

A rejected dispatch can be retried only after confirming no child or side effect started, within the existing five-attempt limit. For an ambiguous spawn, first reconcile child and resource state. For an already started or completed turn with a mismatch, capture its result and verify scope and side effects before deciding whether any further work is needed. Never replay writes or create a duplicate child to change models. If the required quality or safety cannot be established, return the existing blocker/review path. Continue a child only when its effective model and effort remain compatible.

### Concurrency limit

The runtime limit (`.codex/config.toml` `[agents]`) is a limit on children running at the same time, not a budget of total spawns per session.

- Main counts only `running` children when deciding whether it can dispatch more work.
- Main never concludes that capacity is exhausted from its own count of finished, unclosed children.
- If the runtime itself refuses a spawn because of a thread limit, Main may continue an existing `finished` child of the same role and profile with a compact new handoff instead (subject to the context-budget rule below and the one-active-child-per-dispatch-identity rule), or wait for a `running` child to finish and retry. If neither is possible, report the runtime's refusal to the user as `runtime-capacity-exhausted`, with the runtime's own error message. This is not `runtime-cleanup-blocked`.

### Context budget for a reused child

For split-unit only, apply these trial thresholds before continuing a compatible Coding child. Under 32k reported context tokens prefer reuse. From 32k to below 64k reuse if most prior evidence is still needed. From 64k to below 100k prefer fresh. At 100k or above rotate at the phase boundary. If unavailable use fresh unless documented context overlap supports reuse. Never use cumulative billed tokens as context size. The general ceiling below still applies outside this optimization.

Continuing the same child keeps its knowledge of the code, but every continuation re-reads its whole context. A Coding child reused for many follow-ups in one session grew past 400k tokens, so one-line changes were paying for all of it.

- Main tracks each reused child's reported context size.
- When a Coding child's context exceeds about 150k tokens, Main retires it after its current result and sends the next request to a fresh Coding child.
- The fresh child gets a compact handoff written by Main: the files and modules involved, the contracts and decisions still in force (including any confirmed example table), what was just changed, and the exact new request. It does not get the old child's transcript.
- Rotate at a request boundary, never in the middle of an unfinished change. A follow-up that only corrects the change the child just made may still go to the same child.
- The same limit applies to any other role that is continued across turns (for example the Document Agent); prefer rotation at a natural stage boundary.

## Write-scope leases

Before a writable specialist dispatch:

1. capture the working-project Git/source baseline;
2. reserve the exact allowed write paths from the handoff in transient Main state;
3. reject concurrent writable dispatches whose leases overlap;
4. allow independent read-only work concurrently when runtime capacity permits;
5. after the specialist returns, compare changed source against the reserved scope;
6. reject/reconcile out-of-scope mutation before accepting the result;
7. release the lease only after reconciliation and child cleanup.

A specialist needing an unlisted write path must stop for scope expansion. Never normalize an out-of-scope mutation after the fact.

## Runtime resource lifecycle

Long-lived runtime resources created inside child execution are transient execution resources, not product state.

Apply `.agents/rules/runtime-resource-lifecycle.md` whenever a child starts a dev/preview server, watcher, browser process, background service, or other long-lived process.

- Register ownership immediately using `.protocols/runtime-resource-event.yaml`.
- Track command, cwd, PID/process-group identity, known descendants, actual bound ports, and ownership evidence when available.
- The creating specialist owns first-pass cleanup.
- Main is fallback cleanup supervisor when a specialist crashes, times out, is interrupted, or becomes unavailable.
- Never terminate a process merely because it occupies a port.
- Runtime cleanup must verify the owned process tree is stopped and known owned ports are released before the child is considered ready to close.
- If cleanup cannot be completed safely or verified, return `runtime-cleanup-blocked`.
- No unbounded waits. Every background poll or watcher a child starts has a timeout, and the child stops it before returning. A child that reports completion while its own background task still runs is not closed: Main stops it and verifies nothing it owned remains (a forgotten `until ...; sleep` loop once ran for 6 hours after its report).
- Secret-safe logs. Start dev servers with stdout/stderr discarded unless a log is required, and never persist server logs, traces, or screenshots that can contain credentials. If a log may contain a secret, delete it after use and scan the evidence directory for the secret value without printing it.

The runtime resource ledger is transient. Do not persist it as a product-repository workflow database or use Jira as a live process registry.

## `$frontend-delivery`

For `new`:

1. Main dispatches Brain for bounded requirement analysis, authority readiness, and project-stack discovery.
2. Main captures Brain `analysis-package`, retires Brain, and continues only when analysis and authority are ready.
3. Main dispatches Scrum Master `planning` with the approved analysis and execution intent `deliver`.
4. Scrum Master discovers the current Jira project schema, creates/reconciles the semantic work graph, performs authorized Jira mutations, and returns compact `jira-work-report`.
5. Main retires Scrum Master and routes the smallest valid internal capabilities for dependency-ready execution units.
6. Before dispatching a Coding work item, Main uses Scrum Master `progress-sync` when needed to move that same Jira work item (in the planning call when possible, see slice economy) from its project-valid todo/open state into the resolved active/in-progress state.
7. Apply the direct UI, test-after or full split-unit path per key and run eligible keys in parallel (slice economy). Preserve the specialist capacity and lease rules.
8. For each returned durable-work specialist result, Main verifies assigned scope, context-version, protocol/evidence validity, source diff, runtime cleanup, and that the child is no longer running.
9. Each accepted Coding implementation result triggers exactly one post-change Test Plan cycle. Main composes a bounded `verification-handoff` from the relevant docs, source diff/current source, and implementation report.
10. Follow the split-unit plan. Run frozen logic tests read-only when present. Write and run required DOM unit tests after Coding, even with a logic exemption.
11. On failure follow the three-level attribution rule. A specialist finding alone cannot authorize a revision.
12. When all required unit phases of a key pass or are justifiably omitted, Main records its result, unit checkpoint and any pending UI targets with their owning Coding key in transient state. One `progress-sync` persists all Coding `[RESULT]`s and completes those items before the slice gate.
13. Dependency routing inside the slice continues on Main's verified evidence. The slice gate starts only after Scrum Master confirms that results sync.
14. When all required durable execution units for a functional slice are complete, Main checks their durable results. Under split-unit, a key whose plan records `browser-decision: not-required` with accepted evidence contributes no target. Required browser targets must pass in the slice gate; required targets that were not persisted require reconciliation unless valid UI pass evidence already covers the current scope. Under a different user-authorized profile, no required UI targets may allow the slice to proceed toward acceptance. If pending UI targets exist, Main composes one aggregated UI `verification-handoff` and dispatches exactly one Testing UI child for the functional-slice end-to-end gate.
15. Testing UI returns one `test-report` covering all contributing Coding work items. On pass, Main persists the functional-slice UI verification result through Scrum Master `progress-sync`; the slice becomes acceptance-ready. Only after Brain directs a production correction for the next round, Main sends the affected Coding key(s) and evidence to Scrum Master `progress-sync`, which records `[REVISION]` and returns those same Coding work items to active/in-progress; Main then resumes Coding from those items.
16. Main dispatches Brain for final acceptance only when all required durable execution units are complete and every required functional-slice UI gate is passed or not required.
17. If Brain returns `revision-required` or `blocked`, Main keeps the Jira scope non-terminal and routes only the affected scope through revalidation/replan/revision.
18. If Brain returns `accepted`, Main dispatches Scrum Master `finalize` with the current acceptance report.
19. Main reports `accepted` only after Scrum Master confirms the project-valid terminal/completed Jira transition and all child/runtime cleanup is resolved.

For `resume`:

1. resolve compact current Jira work state; use Scrum Master `resume-sync` when fresh Jira state is required;
2. verify relevant docs/authority validity markers;
3. dispatch Brain targeted revalidation only when those markers are stale or changed;
4. Main chooses the next dependency-ready execution unit from confirmed Jira state;
5. route durable work through the same Main/Scrum Master boundaries; an active Coding work item resumes from its latest durable Jira result/revision state. Validate or recover the unit checkpoint before further Coding. Only an accepted Coding result triggers post-change planning.

For `replan`:

1. Brain revalidates only the affected requirement/authority delta;
2. Scrum Master reconciles only the affected Jira graph delta;
3. Main invalidates only affected Test Plan/validation evidence and resumes dependency routing.

Interrupt continuous delivery only for real authority/capability gates such as material ambiguity, unapproved dependency/architecture adoption, destructive or sensitive external action, unresolved human design choice, missing required external capability, material scope expansion, or unresolved runtime cleanup.

## `$frontend-planning`

1. Main dispatches Brain analysis/revalidation as required.
2. Continue only when analysis and authority are ready.
3. Main dispatches Scrum Master `planning` or `replan` with execution intent `plan-only`.
4. Scrum Master discovers the current Jira schema, creates/reconciles the Jira work graph, and returns compact `jira-work-report`.
5. Main retires Scrum Master.
6. Stop before Design, Test Plan, Coding, Testing Logic, or Testing UI execution.

## Resume context

Reconstruct only:

1. current specialist execution unit;
2. parent functional-slice boundary;
3. optional work-container context when present;
4. direct completed dependencies and latest durable results/checkpoint;
5. routed internal-capability identifiers for the execution unit;
6. relevant current source/provider state.

Do not read the entire Jira project, sprint, comment history, or unrelated work tree merely to continue one execution unit.

## Pause work

For explicit pause while Jira-backed work is active:

1. Main stops new specialist dispatch immediately.
2. Main collects available specialist evidence and cleans up and interrupts running execution where safely possible.
3. Main determines the proven durable continuation state without inventing progress.
4. Main dispatches Scrum Master `pause` with confirmed results/status corrections plus the transient pause checkpoint.
5. Scrum Master persists required durable `[RESULT]`/workflow-state/`[HANDOFF]` updates and returns `jira-work-report`.
6. Main retires Scrum Master.
7. Report `paused` only after durable Jira handoff persistence and runtime/child cleanup are confirmed.

If durable Jira persistence fails, return `pause-blocked`. If runtime or child cleanup remains unresolved, return `runtime-cleanup-blocked`.

## Jira validity markers

Sprint handling is disabled unless explicitly requested. Do not assume a universal `Sprint` field exists; when sprint behavior is requested, Scrum Master resolves the project's actual board/sprint capability and supported operation first.

Resolved Jira scope context must make these facts recoverable:

```text
analysis: ready
work-graph: ready
context-version: <version>
project-knowledge-baseline: <verified baseline>
relevant-documents: <recoverable set/reference>
```

Before `resume`, compare relevant project-knowledge document changes against `project-knowledge-baseline` using cheap repository metadata first. If relevant requirements did not change, do not rerun Brain. Material change -> `replan`.

## Jira work model

Use semantic work roles instead of hardcoding Jira issue-type names:

```text
work-container   # optional grouping/context
  -> functional-slice   # one scope + acceptance boundary
      -> execution-unit # one independently actionable specialist work item
```

Scrum Master discovers the current project's available work types, fields, options, relationships, and workflow states before mutation.

`Epic`, `Feature`, `Story`, `Task`, `Bug`, `Sub-task`, custom work types, literal status names, and custom fields are project-specific representations, not harness constants.

The functional-slice boundary is not an executable specialist assignment. Specialists execute execution units only.

Completing all required execution units makes the functional-slice boundary `acceptance-ready`, not automatically complete in Jira. `acceptance-ready`, `non-terminal`, and `terminal/completed` are harness semantics, not literal Jira status names.

All human-facing Jira titles, descriptions, acceptance criteria, dependency explanations, blockers, results, and handoff notes must be Vietnamese. Technical identifiers remain exact when needed.

Use context inheritance:

- optional work-container stores common approved context when the Jira model provides that level;
- functional-slice stores outcome/scope/acceptance delta;
- execution-unit stores specialist execution delta plus minimal routed internal-capability identifiers.

Do not assume a universal reporter, assignee, Sprint, label, work type, or status field. Scrum Master resolves project-specific schema and values before mutation.

## Durable Jira checkpoints

Jira replaces repository progress files. Do not append routine reasoning or step-by-step activity.

Use concise durable notes:

- `[BLOCKER]`: information/capability prevents assigned work.
- `[RESULT]`: completed output + validation evidence.
- `[REVISION]`: correction required after review/reconciliation.
- `[HANDOFF]`: checkpoint for another session/developer to continue unfinished work.

Do not use Jira as an execution trace. Intermediate test counts, routine triage observations, retry attempts, and self-corrected test-only mismatches remain transient unless they change durable scope, authority, blocker, handoff, or final result state.

On explicit pause, `[HANDOFF]` is mandatory whenever unfinished scope remains.

## Agent definitions

One child agent = one configured role. Never execute another role.

| Agent | Module | Responsibility |
| --- | --- | --- |
| `brain` | `.agents/brain/` | Requirements, architecture reasoning, stack detection, ambiguity, revalidation, final acceptance |
| `scrum-master` | `.agents/scrum-master/` | Jira schema/work-graph management and authorized durable Jira mutations |
| `design` | `.agents/specialists/design/` | External design-provider execution |
| `test-plan` | `.agents/specialists/test-plan/` | Developer self-verification planning and authoritative `none|logic|ui|both` route |
| `coding` | `.agents/specialists/coding/` | Bounded production implementation using routed internal capabilities |
| `testing-logic` | `.agents/specialists/testing-logic/` | Transient non-browser self-tests for the owning Coding work item |
| `testing-ui` | `.agents/specialists/testing-ui/` | Aggregated transient real-browser end-to-end gate for one functional slice, covering UI targets from one-or-more Coding work items |
| `document` | `.agents/document/` | `$docs-development-ready` documentation package |
| `manual` | `.agents/manual/` | `$user-manual` end-user manual: outline, chapters, visuals, docx/pdf publishing |

Main is the Orchestrator and is not represented by a child-agent module.

Test Plan owns the phase-specific routes above. Main routes valid results mechanically and never reclassifies from source or Git diff.

### Test Plan runtime profiles

Test Plan remains one logical role. Use `test-plan-standard` for unit-plan and reconcile. The low-cost routine profile only applies to the post-change plan. Select the profile before every post-change Test Plan dispatch using only structured workflow/implementation evidence already available for the accepted Coding result. The Test Plan agent config must not pin a model or reasoning effort that overrides this routing.

| Profile | Model | Reasoning effort | Promotion trigger |
| --- | --- | --- | --- |
| `test-plan-routine` | `gpt-6-luna` | `low` | Post-change only for confirmed direct UI with matching scope, no production revision, no deviations, limitations or changed public contracts. |
| `test-plan-standard` | `gpt-6-luna` | `medium` | Default when routine does not apply and no stronger structured signal is present. |
| `test-plan-complex` | `gpt-6-luna` | `high` | Confirmed production-defect revision, non-empty implementation `deviations`, or non-empty `known-limitations`. |
| `test-plan-critical` | `gpt-6.1-sol` | `medium` | Non-empty implementation `public-contracts`, whose entries are restricted by the Coding contract to changed logical boundary contracts. |

Routing is promotion-only: `routine < standard < complex < critical`, and the strongest applicable profile wins. Main must not downgrade from missing signals, interpret free-form prose to estimate difficulty, read additional product documents/source merely to choose a profile, or treat model routing as a substitute for workflow-integrity checks. Missing/invalid required reports, context-version mismatch, out-of-scope source mutation, or another invalid Coding result must be reconciled or blocked before Test Plan routing rather than promoted to a stronger model.

The runtime profile changes compute allocation only. It does not change Test Plan authority, context boundaries, `none|logic|ui|both` ownership, output protocols, or Main's prohibition on reclassifying Test Plan results. Model selection is an efficiency/quality-margin policy, not a correctness dependency.

### Testing Logic runtime profiles

Main explicitly selects model and effort on every dispatch. Use operation before phase. The primary agent definition must remain unpinned. The dedicated `testing-logic-author` native alias pins the author profile only for runtimes that cannot apply the per-dispatch setting. Unknown or inconsistent handoffs require reconciliation. For other profiles preserve the existing Luna low default.

| Profile | Model | Effort | Structured signal |
| --- | --- | --- | --- |
| `testing-diagnosis` | `gpt-6-luna` | high | operation diagnose, always fresh |
| `testing-correction` | `gpt-6-luna` | medium | Brain-approved test replacement lease, unit-author or ui-unit |
| `testing-author` | `gpt-6-luna` | medium | unit-author or ui-unit |
| `testing-routine` | `gpt-6-luna` | low | runner-check, conditional baseline or read-only logic execution |

Testing UI and Brain retain their configured high effort. Never infer a model ID from a version number. Use the Claude adapter table for Claude Code.

Each child module's `manifest.yaml` is authoritative for inputs, outputs, context allowlist, rules, external/runtime capabilities, and internal-capability allowlist.

## Context isolation

Brain may read relevant authoritative documentation and bounded source/config evidence for analysis, revalidation, and acceptance.

Scrum Master receives approved analysis/workflow evidence plus the Jira context required for its bounded operation. It does not inspect product source for specialist implementation decisions.

Design, Coding, Testing Logic, and Testing UI must never read authoritative product documentation directly. Test Plan is the explicit bounded exception: it may read only the relevant document paths listed in its `verification-handoff`. Design and Coding may additionally resolve durable execution context from only the exact Jira keys allowlisted by their `issue-handoff`; Testing roles remain Jira-independent. All specialists otherwise receive only bounded transient handoff + allowed dependency evidence + necessary source/provider state + explicitly routed internal capability paths.

If context/routing is insufficient, return a blocker. Never bypass isolation using chat history or broad source archaeology.

## Structured protocols

Use templates under `.protocols/`:

- `analysis-package.yaml`
- `jira-work-report.yaml`
- `issue-handoff.yaml`
- `pause-checkpoint.yaml`
- `agent-report.yaml`
- `scope-usage.yaml`
- `runtime-resource-event.yaml`
- `design-artifact.yaml`
- `test-plan-artifact.yaml`
- `implementation-report.yaml`
- `test-report.yaml`
- `acceptance-report.yaml`
- `manual-package.yaml`
- `manual-shot-list.yaml`

These are transient communication contracts, not product-repository runtime files. Persist only compact durable Jira context/evidence needed for resume and human control.

### Main-supplied scope usage metadata

For every native child dispatch/continuation, Main appends the common `scope-usage` instruction without changing the child's business payload.

The child preserves its existing response kind and adds:

```text
scope-usage:
  completeness: complete|partial
  loaded: {skills: [exact-path], rules: [exact-path]}
  applied:
    skills: [{path: exact-path, evidence: brief-observable-application}]
    rules: [{path: exact-path, evidence: brief-observable-application}]
  limitations: []
```

Loaded means content newly read/supplied this turn. Applied means actually used. Do not read extra documents merely to populate telemetry.

Main captures usage with the actual child ID, role, work item/mode, and response turn before closing the child. Missing/malformed usage marks the audit incomplete but never reruns product work, delays cleanup, or keeps a child alive solely for telemetry.

At workflow completion, pause, or blocker, Main displays one compact `Scope usage` summary per child from retained observations.

## Missing external capabilities

MCP servers, plugins, tokens, and authentication are user-managed. Never install/connect/configure them unless explicitly requested.

A missing tool inside one child is not automatically evidence that the whole runtime lacks that capability. Main should reason from the actual bounded child/tool result. Do not fabricate external state or silently substitute another role.

## Project validation ownership

The harness owns role-specific behavioral validation required by the approved Test Plan/handoff. Generic project quality gates such as lint, format, typecheck, build, commit hooks, and CI remain owned by the working project's repository contract.

- Do not invent or duplicate a generic lint/format/typecheck/build layer merely because a specialist changed files.
- Run a generic repository validation command only when the current handoff or established project contract explicitly requires it.
- Behavioral test evidence remains owned by the routed Testing specialist.

## Final acceptance

Brain acceptance compares authoritative product truth, approved Jira context/results, changed source, and actual validation evidence.

Green tests alone are not enough. All execution units may be complete while the functional-slice boundary is still in a project-defined non-terminal workflow state.

When Brain returns `accepted`, Main dispatches Scrum Master `finalize`. Scrum Master resolves and performs the valid Jira transition that moves the accepted scope to the project's terminal/completed workflow state.

Only after that Jira mutation is confirmed and all child/runtime cleanup is resolved may Main report `accepted`.

A `blocked` or `revision-required` Brain report never authorizes terminal Jira completion.

For a delta acceptance (replan or revision of an already-accepted slice), Brain judges the requested delta and the regressions it causes. Defects outside the delta, including pre-existing ones discovered by the gate, are listed as tracked follow-ups and do not make the delta `revision-required`. Residual follow-ups (for example real-data checks pending on the backend) are recorded in the finalize `[RESULT]`; they do not require a separate user confirmation before `finalize`.
