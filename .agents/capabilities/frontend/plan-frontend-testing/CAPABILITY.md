---
name: plan-frontend-testing
description: Plan pre-change unit cases from approved requirements and post-change verification from bounded implementation evidence. Use only for Test Plan; do not write or execute tests.
---

# Plan Frontend Testing

## Purpose

For `unit-plan`, follow the pre-change phase in the Test Plan module. Return only non-DOM unit cases grounded in requirements without access to the proposed contract (`logic`) or a justified presentation exemption (`none`). Stop before the post-change instructions below.

For `reconcile`, bind the independent cases to the callable contract without revising their meaning. Return the preserved plan with bindings or explicit gaps and stop.

For split-unit `plan`, keep `test-write-scope.logic` empty. Include `logic` for frozen cases and `ui-unit` for component interactions or rendered state. Give only `ui-unit` a separate component test lease. Include deferred DOM requirements even when logic was exempt. Select `both` for any nonempty `unit-phases`, otherwise `ui`. Always retain the separate browser gate. Apply the broader route choices below only under other authorized profiles.

This capability does not define a standalone tester/QA workflow. It does not attempt exhaustive functional-requirement testing and does not replace Brain final acceptance.

## Evidence boundary

Read only:

1. the assigned transient `verification-handoff`;
2. product documents explicitly listed in that handoff;
3. the supplied source baseline/current state and changed-file/diff evidence;
4. bounded nearby source/config needed to understand the changed behavior;
5. the current implementation report;
6. previous Test Plan/test evidence when Main supplies it for delta revalidation.

Do not scan unrelated product docs, unrelated source, or chat history.

## Decide self-test route

Identify only verification targets justified by the actual change and its relevant product behavior/risk.

Choose exactly one route:

- `none`: no additional Logic/UI self-test is justified for the current Coding change;
- `logic`: unit/component/integration self-test is required after this Coding result;
- `ui`: real-browser UI self-test is required at the functional-slice end gate;
- `both`: run the selected non-browser phases after this Coding result and retain UI/browser targets for the functional-slice end gate.

Test Plan alone owns this classification. Main and Scrum Master must not reinterpret it. Timing is fixed by the harness: Logic is per Coding result; UI is end-to-end at the functional-slice end gate.

Do not require a test merely because an acceptance criterion exists. Relevant product requirements provide behavioral context; the source change and risk determine the developer self-test scope.

## Verification targets

For each target record:

- the changed behavior or regression risk being checked;
- the exact evidence that made it relevant;
- the smallest useful test layer;
- bounded scenarios;
- expected evidence;
- bounded test-write scope when new/updated tests are required.

Avoid duplicated coverage across layers unless the layers prove materially different risks.

Stay inside the handoff's `verification.target-budget` (default: the requested behavior plus the direct regression risk of the chosen fix). Use only `verification.viewports`. For each UI target, say whether it needs real data or a small labelled fixture is enough, and plan large real-file loads at most once per gate. Out-of-budget risks go to `residual-risks` as one line, not to new targets.

## Revision revalidation

When Main supplies a later accepted Coding result after a production-defect revision:

1. compare that Coding change against the source state covered by the previous Test Plan/test reports;
2. retain still-valid verification targets/evidence;
3. invalidate only targets affected by the new Coding change or approved relevant-document delta;
4. return a route for the affected verification only.

A test-only mismatch or Testing result must remain inside the current Testing lifecycle and must not trigger a new Test Plan cycle by itself.

## Output

Return `.protocols/test-plan-artifact.yaml` plus `.protocols/agent-report.yaml`.

Do not write product/test source, execute tests, update Jira, create Jira work items, or perform final product acceptance.
