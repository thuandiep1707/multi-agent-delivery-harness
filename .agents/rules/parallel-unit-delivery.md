# Parallel code and unit tests for one Coding key

Main applies this rule only in split-unit delivery. Keep one active Coding child at most. No cross-key scheduling, new role, Jira item or global concurrency change. Start independent branches with fresh native children without inherited chat context. Use the planned Coding continuation below for implementation. Reserve capacity for both and send both handoffs before waiting for results. Handle either completion order. On dispatch failure reconcile actual child state before retrying. Preserve valid work and report unavailable prerequisites without pretending the pair ran.

## 0. Scope, setup and dispatch economy

Use `.agents/rules/unit-test-scope.md` for selection and paths. Brain reports project test infrastructure and conventions. Main supplies sanitized metadata only, never configuration contents to logic roles. Test Plan decides required layers. When a needed layer first emerges during read-only planning, settle the read-only pair, resolve any contract gaps, then handle approved setup before final reconciliation on the refreshed baseline. Never run setup concurrently with product writes. Missing unused tooling never blocks a task. Use proven project setup when its package, manifest, lockfile, runner environment and discovery configuration still match. Check only affected capabilities on change.

For missing required unit infrastructure, use a bounded setup step on the same active key after readiness and visual gates and before the production round. Require an explicit project policy or user approval covering runner, versions, packages and config changes. Without it, obtain the missing decision once. Never select a framework silently. Plan-only records the need and stops. Setup cannot resolve a contract gap or bypass any gate.

1. Main assigns one Coding `runner-setup` phase an exclusive lease for approved manifests, lockfiles and configuration only. Do not mix it with behavior changes or run it during an active contract round.
2. Testing Logic `runner-check` verifies discovery and execution for each needed unit capability via an isolated control. Use an existing eligible test or a temporary minimal control under the intended test path in a disposable snapshot. Include a render check for DOM capability. Require a nonzero passing count and cleanup. Never treat runner checks as product evidence. Block failed setup, record exact limitations and route any correction via Brain.
3. Preserve setup evidence in source configuration and owner checkpoint. Recapture the baseline and refresh affected planning inputs before freeze. If a new need surfaces after freeze, report the blocker at round end, then perform authorized setup before the next round. Reuse unchanged verified setup across tasks within the same project scope.

### Dispatch budget for a first successful implementation

Count each spawn or continuation once. These targets exclude shared Brain, Jira, Design, setup, failure handling and slice browser work. Never skip required evidence to hit a number.

| Scope | Pre-change | Build | Post-change | Dispatches |
| --- | --- | --- | --- | --- |
| presentation | none | implement | plan | 2 |
| ui-behavior | none | implement | plan, ui-unit | 3 |
| logic | contract, unit-plan, reconcile | implement, unit-author | plan, logic | 7 |
| mixed | contract, unit-plan, reconcile | implement, unit-author | plan, logic, ui-unit | 8 |

## 1. Scope selection

Main uses only Brain's structured `execution-characteristics` matched to this whole key by scope references, context-version and verified baseline. Brain supplies facts during existing analysis. Test Plan retains sole authority over test selection. Never derive eligibility from issue text, task size, source extension or a missing field. On resume recheck provenance. Require existing authority, user examples, active Jira state, dependencies, visual evidence and any approved runner setup before writes.

| Scope example | Required route |
| --- | --- |
| Change button color only, confirmed inputs | presentation |
| Open an existing dialog on click, no public interface change | ui-behavior |
| New price calculation with no DOM change | logic |
| Price calculation plus displayed result | mixed |
| Missing flags, stale baseline, changed public boundary or unresolved impact | full preflight, never direct-ui |

**Direct UI path.** Require both presentation and DOM flags to be known booleans. Require explicit `independent-business-logic: false`, `public-interface-change: false`, `uncertainty: false`, approved observable outcomes, complete evidence references and a current baseline. With those prerequisites, DOM interaction true selects ui-behavior. Otherwise require explicit DOM false and presentation true for presentation. Any missing, contradictory, stale or unknown fact uses the full path below. Unresolved authority always blocks. Neither contract drafting nor pre-change Test Plan nor binding reconciliation is required when there is no callable business boundary. This exception never permits partial logic coverage.

Main records the no-logic reason, immutable scope, source identity, context, outcome references and round before the production lease. Freeze their canonical digest (sorted JSON keys, compact separators, UTF-8, array order preserved) as `scope-sha256`. Use `preflight: direct-ui`, an exempt logic checkpoint, authoring status exempt and empty case and binding lists. Persist the scope evidence, outcome references and digest through the existing checkpoint. On resume revalidate against the original inputs and any verified implementation delta. No synthetic contract, contract hash, draft version, reconciliation pass or test-author child. For a known DOM target check the approved runner prerequisites before writes. Start at Coding implement, validate the production-only diff and report against the frozen scope, and join with the explicit exemption. Run exactly one fresh post-change plan for each accepted implementation, then the applicable DOM checks and required slice browser gate. Test Plan derives expectations from approved outcomes and uses the actual diff only to find interactions, selectors and impact. New DOM coverage may increase the budget. Missing DOM tooling is never an exemption.

**Escape.** Coding stops before any unapproved logic or interface write. If a mismatch appears later, withhold completion and invalidate the direct exemption. Preserve edits and the original baseline. Send the gap to Brain at the round boundary, then run full preflight on corrected scope before further production writes. Use an isolated original baseline for independent planning and authoring. Block if that baseline cannot be recovered. Never use candidate code to supply independent expected outcomes.

**Full path.** Apply sections 1a and 2 to logic, mixed and uncertain scopes. Only skip redundant steps for still-valid frozen artifacts with identical owner, authorized scope, baseline and version. Preserve the preflight stop rule on every gap.

### Context and child economy

Default to one Coding child in two separate turns for `contract` → `implement`. Before releasing the first result, record it as finished with a planned continuation, release its resources and retain it only until the immediate preflight concludes. Give no production permission until successful reconciliation and freeze. Continue with a new implementation handoff and exact lease only for the same key, role, profile, authority, baseline and revision with no independent cases, test artifacts or cross-branch context. Reconfirm read restrictions and unchanged inputs. Otherwise retire and spawn fresh. Never send the reconciliation transcript. If blocked, paused, revised, retired or unresumable, use a fresh child. Never create concurrent Coding children.

Apply the context budget in AGENTS.md. Prefer fresh for logic execution. Always use fresh contexts for independent planning, reconciliation, post-change planning, diagnosis, Brain arbitration, acceptance and changes between logic and DOM. No continuation may carry an incompatible read scope or silently change the model or effort.

For every phase send only identity, applicable controls, required evidence and routed inputs. Omit unused template branches and comments. Keep restrictions, required fields, explicit false values and meaningful empty lists. Use stable references where the role may resolve them. Never relay whole Jira descriptions, child history, raw logs or irrelevant rule packages. Execution receives only approved selectors, relevant case assertions, hashes, command and sanitized outcomes. Collect actual phase metrics in transient Main state. Count starts separately from continuations and separate elapsed time from tokens. Missing metrics remain unknown.

## 1a. Independent design and cases## 1. Independent design and cases

Start after authority, examples, dependency, Jira active-state and required visual gates. Capture one bounded source baseline including relevant staged, unstaged and untracked inputs. Bind both branches to owner, context-version, baseline and contract-version assigned by Main.

- Coding receives a read-only `contract` issue handoff. Apply normal Coding compute and Jira restrictions. Return the minimal callable interface in `implementation-contract` and an agent report. No skeleton, implementation, test cases or production writes. This result never triggers post-change planning or completes the item.
- Test Plan receives `unit-plan` at standard runtime. Use listed docs, confirmed examples, baseline identity and sanitized runner metadata only. No proposed contract, design transcript or candidate source. Return independent inputs, expected outcomes and requirement references for non-DOM cases, plus deferred DOM requirements. For no logic use a reasoned exemption.

### Mandatory preflight for the whole Coding key

Except for proven no-logic decision reuse above, send both read-only results to fresh Test Plan `reconcile`. Require unchanged baseline, matching owner, context and contract revision, unique IDs, unchanged cases and references, and a ready plan. A compatible result covers every required logic case exactly once with an unambiguous callable binding, all six checks passed and no gaps. For exemption require agreement on no independent logic, a reason, no logic bindings or cases and preserved DOM references. Missing evidence fails closed. Main checks structure and coverage, never substitutes its own semantic judgment.

Any partial, incompatible, ambiguous or unverified mapping stops the entire owning work item before writes. Do not start Coding implementation, author any subset of tests, or grant either lease. Main sends the compact discrepancy report and relevant authority to Brain for targeted revalidation. Brain decides the correction direction. Only Main dispatches the existing Coding role in read-only `contract` phase to revise the affected draft under a new revision. Supply only interface gaps and Brain direction, no independent expectations. Preserve independent case payloads and their original provenance. Bind them to the new draft revision in a fresh reconcile handoff and rerun full reconciliation. No automatic bypass even with Brain approval. If product truth changes, follow revalidation and Jira replan first. If unresolved or the same gap repeats without new evidence, persist a blocker through Scrum Master and stop retrying. Draft corrections occur before the execution round starts.

| Evidence | Required action |
| --- | --- |
| Two required cases, one missing binding | Stop both writers and ask Brain for direction even if the other case passes |
| Matching numeric type, cents expected but dollars supplied without an approved conversion | Fail C04 and stop before freeze |
| Both roles confirm no logic, with reason and DOM targets retained | Allow implementation and require post-change UI planning |
| Brain approves a revised draft | Recheck every binding before freeze |
| New dependency discovered after freeze | Keep this round immutable, finish feasible work and report the proposal to Brain |

### Frozen execution round

Main freezes the implementation-contract object, ordered behavioral case list and binding list together by recording SHA-256 digests of their canonical JSON (sorted object keys, compact separators, UTF-8, preserve array order). Keep original payloads for comparison. An exemption uses empty case and binding lists with a recorded reason. Track each dispatch by owner, context, phase and contract revision. Each writable lease names its source root. Only a compatible reconciliation permits freezing. Start the numbered round at freeze. An approved next-round test replacement additionally requires the previous hash and exact scope under the failure attribution rule. A frozen decision authorizes implementation, never verification success. Coding receives only its contract, approved examples and production scope. Never pass independent tests, case artifacts or the other branch's workspace.

## 2. Implementation and independent authoring

For new logic work, before production writes create a private writable snapshot outside the product repository from the captured baseline. Include required existing tests, project config and usable dependencies. Verify relevant file identities, including dirty inputs. Do not copy secrets or share writable dependencies, caches, outputs or links into the live checkout. Separate the runner's runtime inputs from the agent-visible test files. In `unit-author` and `logic`, enforce the test-only read policy in `.agents/rules/testing.md` against baseline and candidate alike. Send only the frozen contract, scoped cases, bindings, sanitized runner metadata, identities and exact test paths. Strip production diff, implementation report, raw logs and source-bearing test evidence. Main checks protected file hashes outside the testing agent. Require runtime-enforced isolation from production source for the testing agent and from pending tests for Coding. A different cwd or prompt alone is insufficient. If unavailable, return a bounded isolation blocker before dispatch. Register ownership and cleanup with Main.

- Verify the scoped test-only read policy again before post-change logic execution, including resume and reused tests. Only the runner may load the accepted source.
- Dispatch Coding `implement` in the working project with a production-only lease and Testing Logic `unit-author` in the snapshot with frozen contract, reconciled plan and exact test-only lease. Neither waits for the other or reads the other's evolving output. No shared test configuration edits. For exempt logic run Coding alone. For valid reused tests keep them protected and skip reauthoring.
- Require a working runner, per-case assertion evidence and baseline outcomes. An expected failure from absent behavior is preparation evidence. Explain existing passes. For a missing contracted symbol require a passing runner control, using verified setup evidence on matching inputs when no existing test is available. Block unusable tooling. Verify all case IDs, expectations, selectors, artifact digests, file hashes and changed paths, including new files. Freeze test code before viewing candidate behavior or running against it.
- Hold whichever result arrives first. For a reused or exempt test branch, verify the applicable checkpoint instead of transferring files. Require both valid results (or exemption), matching versions, unchanged contracted interface, bounded diffs and released child resources. Keep the snapshot under Main ownership through transfer. Reserve exact test destinations, compare their preimages and protected dependencies to baseline including absence for new files. Reject path escapes, symlinks, collisions or drift. Transfer only authorized test changes byte-for-byte, never merge content or overwrite concurrent edits. Verify resulting hashes and unchanged production diff. Release the lease and remove only owned scratch resources. On incomplete transfer record the verified subset and reconcile before continuing.
- Only this join allows Main to accept implementation for post-change planning. Preserve the isolated production diff and implementation report separately from test changes. No Jira completion at join.

## 3. Verification

Run one post-change Test Plan on the accepted implementation. Check the split-unit route table in AGENTS.md. For mixed work launch separate Testing Logic children for read-only frozen `logic` and writable `ui-unit` together when runner outputs, caches, source reads and leases are independent. Otherwise serialize just these checks. Use the post-change impact assessment. Prefer a full bounded rerun for cheap per-key unit checks. For expensive targets retain only demonstrably equivalent evidence, rerun uncertain targets and block if required evidence cannot be obtained. Test-only corrections rerun affected tests without another post-change plan. Pin exact test selectors, isolate coverage output and prevent automatic snapshot updates. No browser execution here. Match each assertion to the expected outcome, not merely its ID or pass count. Verify all selected cases ran and protected hashes still match. Merge evidence for the same production state. Only then persist completion and pending browser targets through Scrum Master.

## 4. Branch coordination and recovery

| Event | Main action |
| --- | --- |
| One result ready, peer running | Validate and hold the result, freeze valid authored tests, keep the peer running. No premature join. |
| One side fails, blocks or is interrupted | Continue only work whose declared inputs, authority, leases and isolation still hold. Otherwise stop dependent work and preserve the verified subset. |
| Both settle | Join only matching complete evidence, otherwise route blockers and failures to the required review. |
| Timeout or uncertain dispatch | Verify child and resource state. No duplicate start, blind retry or assumed completion. Apply existing retry rules only after proven absence of side effects. |
| External edit during either branch | Preserve the edit. Stop affected transfers, compare each relevant input and destination against its preimage. Reconcile stale evidence before any new lease. |
| Explicit pause | Stop new dispatch, capture recoverable branch artifacts and pending reviews before cleanup. Confirm the existing Jira handoff before reporting paused. |
| Abrupt interruption | Rebuild from last durable evidence and current source. Never infer a pass or authorization from a file or hash alone. Missing evidence means pending. |

Use recoverable content or durable references alongside digests for contract, binding list, original cases, phase results and pending authorizations. For resumed writes verify ownership and source preimages including staged, unstaged and untracked files. Reuse a completed branch only when all relevant inputs and its result still match. If the original baseline cannot be recovered, block affected work. No new local workflow state. No new cross-key scheduling.

## 5. Attribution and recovery

- For all verification failures Main follows `.agents/rules/failure-attribution.md`. No correction, including test-only fixes, until mandatory Brain review at round end authorizes the next round. Combine that review with any round-end contract review.
- Never edit, replace or rebind a frozen contract or change expected outcomes within a round. Collect proposals with evidence and affected IDs. Finish independent work against the original contract. Mark impossible checks blocked without forcing incorrect code, joining mismatched results or claiming completion. Once both branches and feasible checks settle, Main sends the round summary and proposals to Brain for targeted revalidation before completion. No drift means normal verification and acceptance continue.
- If Brain directs contract or case revision, Main starts the next preflight for the same key with a new draft version. Invalidate only affected artifacts, preserve unaffected evidence, require complete reconciliation and freeze before the next round. Re-author affected tests from the isolated baseline. A test-only repair never triggers post-change planning. A revised production result always triggers one new post-change plan.
- On interruption stop new dispatch per pause rules. On a branch failure preserve the independent branch if its inputs remain valid. Do not accept or close the item while a required result is missing. Track each branch separately. Preserve completed source and verified tests when safe. For unjoined tests without a recoverable artifact, record authoring as pending before cleaning scratch space. Have Scrum Master carry compact recoverable contract, cases, bindings, hashes and branch states in the existing owner checkpoint. Keep transcripts, raw handoffs, temporary paths and process state out of Jira. On resume verify approved context, identities, baseline, artifacts and current file hashes. Reuse valid results, dispatch only missing work, and never claim isolation from an unrecoverable baseline. If the baseline cannot be recovered, block affected authoring.
