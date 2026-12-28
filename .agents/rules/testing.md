# Frontend Developer Self-Testing Rules

Apply this rule only to transient Testing Logic or Testing UI self-verification selected by the current Test Plan for one owning Coding work item.

Testing is not a separate Jira work stream. Test Plan, Testing Logic, and Testing UI do not create Jira work items, do not update Jira, and do not perform final product acceptance.

## Authority and boundary

For split-unit logic work (`runner-check`, `unit-author`, `baseline` and `logic`), apply this hard project-file boundary before any general rule or capability:

- Exclude product DOM tests even under a matching suffix. For runner-check only, use the scoped synthetic control, sanitized metadata and disposable paths without a product contract. A synthetic DOM probe may render an inert element without accessing product UI. For unit-author, baseline and logic use the handoff, frozen contract and cases, approved bindings, runner metadata and scoped test files only. The project file allowlist is the intersection of explicit paths and exact case-sensitive suffixes `.test.js` or `.test.ts`. Resolve paths inside the assigned root. Reject links and escapes. Deny everything else including `.test.jsx`, `.test.tsx`, source, configuration, fixtures and helper files. Author only within the test lease. Execution has no writes. Runner-check may create a leased temporary control only in a disposable snapshot.
- No indirect access through shell, Git, generated tests, mocks, source maps, coverage, stack traces or logs. No source inspection through runtime reflection. Only the isolated runner may resolve contracted imports and load dependencies for execution. Consume only sanitized outcomes by case, assertion and failure category. Never mock the boundary under test. Report actual access limits using the isolation fields supplied by Main. Missing inputs, unsafe runner output or policy violations block the affected phase.
- Only post-Coding UI phases (`ui-unit` and browser `ui`) may inspect explicitly listed component, markup, styling and UI framework files needed for their targets. Use a separate context. Do not transfer UI source back to logic roles.

For other profiles follow the handoff, plan and authorized source and runner scope. Never broaden a lease.

Never read `.docs`; Test Plan supplies approved expectations from the contract and phase-appropriate evidence.

Do not broaden the Test Plan scope, infer additional product requirements, or turn self-verification into exhaustive functional testing.

## Role ownership

- Testing Logic owns only selected unit/component/integration self-tests and their harness.
- Testing UI owns only selected Playwright/real-browser self-tests and browser harness.
- Testing Logic never writes/runs Playwright/E2E/browser tests.
- Testing UI never writes or runs unit tests, including DOM component tests.
- Neither role writes production behavior.
- A production defect returns to Main for the same owning Coding work item.

## Execution timing and no-loop lifecycle

- Under split-unit, Testing Logic authors only non-DOM logic/function tests without execution alongside production implementation (`unit-author`) using the frozen contract and reconciled cases. Freeze assertions and hashes first. Conditional `baseline` comparisons run separately after join and planning. After Coding, use the `both` plan's `unit-phases` to dispatch each selected phase once. In `logic`, run prepared tests read-only. In `ui-unit`, write and run DOM-dependent component tests under a distinct lease, even if logic was exempt. Never revise a frozen assertion or helper. Report suspected frozen test defects to Main.
- Under other profiles, follow the selected Logic timing and lease. Allow at most one Testing Logic child per phase and plan artifact.
- Testing UI runs once at slice end using the aggregated UI targets.
- For one functional-slice UI gate, Main dispatches at most one Testing UI child using the aggregated UI-relevant Test Plan artifacts.

For split-unit, preserve evidence and stop the affected check on any unexpected failure. Never perform local test fixes or driver repairs in the failed round. Report to Main and clean up. For diagnosis return failure-diagnosis and agent-report only, with no writes or execution. Only a scoped Brain-authorized next round can apply a correction.

For other profiles with writable, unfrozen tests keep routine test iteration local. In `unit-author`, stop once preparation evidence is complete, without executing tests. For other writable verification use this loop:

1. run the narrowest selected verification;
2. diagnose against the Test Plan target and current production behavior;
3. if the mismatch is proven test-only and inside allowed test-write scope, fix only the test/harness;
4. rerun until the selected target passes or a non-test boundary is reached.

Do not return to Main between routine test-only iterations.

Return to Main only when:

- selected verification completes;
- evidence indicates a production defect;
- authority/scope is insufficient;
- required external/runtime capability is unavailable; or
- cleanup cannot be completed.

A routine mismatch within the lease must not trigger a new Test Plan or new Testing child. A Testing result also never triggers Test Plan directly; the next post-change Test Plan cycle starts only after Main accepts a later implementation result. Corrections of proven case errors use the separate versioned pre-change planning path.

A suspected production defect ends the affected verification. Return observed evidence and owners to Main. Under split-unit every failure requires Brain review before any revision. Testing never mutates Jira.

## Failure attribution

A failing broad suite does not automatically become current change scope.

Use:

- `current-change`: reliable evidence ties the failure to the current changed behavior/source state;
- `pre-existing`: reliable baseline shows the failure existed before the current change;
- `unknown`: evidence cannot establish attribution.

Pre-existing or unknown failures are reported as limitations/blockers only when the selected verification target or repository-required gate depends on them. Do not silently adopt unrelated remediation.

## Test placement

Apply `.agents/rules/unit-test-scope.md` for split-unit project placement. Preserve compatible repository conventions first, then use root `tests/**/*.test.ts` or `tests/**/*.test.js`. Keep permanent unit tests in product source. Other profiles retain their existing conventions.

## Test design

- Verify observable behavior/risk selected by Test Plan, not private implementation details.
- Use the smallest useful layer and deterministic seams.
- Do not duplicate coverage across layers unless Test Plan identifies a distinct risk.
- Never weaken assertions, lint/type rules, runner configuration, or production behavior merely to make tests pass.
- Write only inside `verification.allowed-test-write-paths` supplied by Main from the Test Plan.

## Gate economy (browser gates)

These apply to every Testing UI gate and follow `AGENTS.md` → "UI gate economy".

- **Stay inside the target budget** in `verification.target-budget`. Do not add checks the handoff did not list, even "cheap" ones.
- **Viewports:** run only `verification.viewports`. Never add mobile/tablet widths on your own.
- **Browser mode:** launch a headed browser on the hardware GPU (`headless: false`, `--ignore-gpu-blocklist`, `--enable-gpu-rasterization`). Before measuring, read and record `UNMASKED_RENDERER_WEBGL`. If it reports SwiftShader, llvmpipe or another software renderer, return `blocked` with the renderer string instead of continuing slowly.
- **Real vs fixture data:** load large real files once, only for the target that needs them. Use small labelled fixtures for structural checks. Label every fixture-based result; never report a fixture as real evidence.
- **Driver hygiene:** keep drivers and evidence under the scratchpad, reuse earlier drivers/helpers when the handoff points to them, and preserve driver failure evidence for review. A driver error is a test-only mismatch, not a product failure.
- **Locale/account state:** restore any account preference you changed (locale, theme) before returning.

## Runtime resources

If test execution starts a long-lived server, watcher, browser process, or background service, apply `.agents/rules/runtime-resource-lifecycle.md`.

Track and clean only resources proven to be owned by the current child. Never terminate a process based only on port occupancy.

Never leave a background wait loop, watcher or poll running when you return. Give every poll a timeout. Before your final report, list your own background tasks and stop any that are still running.

When the handoff says a dev server is shared, either attach read-only (never start/stop/restart it) or, if you are the designated starter, hand it over to Main under `handed-over-to-main` instead of stopping it. Start dev servers with output discarded so credential-bearing logs are never written to disk.

## Completion

Return one `test-report` and one `agent-report` directly to Main.

`test-report.scope.coding-execution-keys` identifies the owning durable Coding work item(s); it does not represent separate Jira testing work.
