# Parallel code and unit tests for one Coding key

Main applies this rule only in split-unit delivery. Keep one active Coding child per key, and more than one key only as `AGENTS.md` slice economy allows. No new role, Jira item or global concurrency change. Start independent branches with fresh native children without inherited chat context. Use the planned Coding continuation below for implementation. Reserve capacity for both and send both handoffs before waiting for results. Handle either completion order. On dispatch failure reconcile actual child state before retrying. Preserve valid work and report unavailable prerequisites without pretending the pair ran.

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
| standard-risk logic (test-after) | none | implement | plan, unit-author, logic | 4 (3 with Main-run), plus ui-unit |
| logic | contract, unit-plan, reconcile | implement, unit-author | plan, logic | 7 (5 on the light logic path: no post-change plan, Main-run verification when green) |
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

**Escape.** Coding stops before any unapproved logic or interface write. If a mismatch appears later, withhold completion and invalidate the direct exemption. Preserve edits and the original baseline. Send the gap to Brain at the round boundary, then run full preflight on corrected scope before further production writes. Recover original scope, identities and independent inputs before authoring. Require runnable original source only for required comparisons. Never use candidate code to supply independent expected outcomes.

**Test-after path.** For keys that `AGENTS.md` slice economy classes as `logic-risk: standard` with known `public-interface-change: false` and `uncertainty: false`. Freeze the approved scope, outcome references and digest as for direct UI, with `preflight: test-after` and the logic checkpoint pending. Coding implements from the approved outcomes and reports the callable bindings. The post-change Test Plan derives each expected outcome from the documents and examples, never from the implementation, and uses the diff only to bind cases to callables. Freeze those cases, dispatch Testing Logic `unit-author`, then run `logic`. The authoring role still reads no production source. A failure goes through attribution as usual. If Coding or Test Plan finds a changed public boundary or a high-risk condition, stop and use full preflight.

**Full path.** Apply sections 1a and 2 to `logic-risk: high`, changed boundaries and uncertain scopes. Only skip redundant steps for still-valid frozen artifacts with identical owner, authorized scope, baseline and version. Preserve the preflight stop rule on every gap.

### Context and child economy

Default to one Coding child in two separate turns for `contract` → `implement`. Before releasing the first result, record it as finished with a planned continuation, release its resources and retain it only until the immediate preflight concludes. Give no production permission until successful reconciliation and freeze. Continue with a new implementation handoff and exact lease only for the same key, role, profile, authority, baseline and revision with no independent cases, test artifacts or cross-branch context. Reconfirm read restrictions and unchanged inputs. Otherwise retire and spawn fresh. Never send the reconciliation transcript. If blocked, paused, revised, retired or unresumable, use a fresh child. Never create concurrent Coding children.

Apply the context budget in AGENTS.md. Prefer fresh for logic execution. Always use fresh contexts for independent planning, reconciliation, post-change planning, diagnosis, Brain arbitration, acceptance and changes between logic and DOM. No continuation may carry an incompatible read scope or silently change the model or effort.

For every phase send only identity, applicable controls, required evidence and routed inputs. Omit unused template branches and comments. Keep restrictions, required fields, explicit false values and meaningful empty lists. Use stable references where the role may resolve them. Never relay whole Jira descriptions, child history, raw logs or irrelevant rule packages. Execution receives only approved selectors, relevant case assertions, hashes, command and sanitized outcomes. Collect actual phase metrics in transient Main state. Count starts separately from continuations and separate elapsed time from tokens. Missing metrics remain unknown.

## 1a. Independent design and cases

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

### Source identity

Every `source-state`, `source-baseline` and `current` value is a canonical identity produced by `.agents/tools/source-identity.sh snapshot`, never free text and never written by a child. Main runs it on a bounded set: the key's lease paths, frozen and authored test files, listed documents, protected dependencies and the runner configuration. Reports carry only `src:` plus 16 hex characters. A `src:` value is only comparable with another taken from the same path set, so record the set (sorted paths) in the checkpoint once and reuse that exact set for every snapshot of the key; add a path only with a new baseline. Observed in trial 2: two snapshots with different sets gave two different values for the same state. The checkpoint keeps the full snapshot (`source-snapshots`) so that resume and the changed-file diff work without the original working tree.

| Case | Recorded as |
| --- | --- |
| A new file git does not track | `untracked` with the git blob id of its raw bytes |
| A tracked file edited and not staged | `modified`, working blob id and the HEAD blob |
| A file partly staged | `staged+modified`, working blob id, HEAD blob and index blob |
| A path in the set that does not exist yet (a destination preimage) or was deleted | `absent` |
| A dirty file outside the set | Counted in `dirty-outside-set` (count and digest only). A change in it between two snapshots triggers the external-edit rule |
| A symlink | `symlink` with its target text, never followed. In a lease it is rejected as already required |
| A path git ignores | Hashed as `ignored` and flagged, since git cannot see it |
| Not a git repository | `vcs: none` and `head: null`. Identity rests on file hashes only. A child may not claim the repository is not git |
| Equal digests | The states are identical. No per-file comparison is needed |
| Different digests | `snapshot diff` yields the changed paths. These feed the rerun selection |
| A report whose `source-state` is not `src:` plus at least 12 hex characters | Rejected at the structural stop gate |

Hashes are over raw bytes with no newline normalization. Take a snapshot before the production lease, at join, before each verification phase and at every accepted result. Compare before relying on a prior pass. A set Main left out cannot be seen per file and appears only through `dirty-outside-set`.

### Tool check before dispatch

Before any dispatch that names a runner, a validation tool or a format command, Main checks mechanically that each exists in the working project without network access (`node_modules/.bin/<tool>` or `npx --no-install <tool> --version`). Record each result as `tool-check` on the handoff.

| Missing tool | Action |
| --- | --- |
| The test runner or a framework the frozen cases need | Block before any write and report the missing capability |
| A generic project check named in `required-validation` (type check, lint) | Remove it from the required set and record `not-run: tool missing` as a limitation. Never require what cannot run |
| The configured format command | Record `format-normalization: not-available`, as in the format rule |

### Frozen execution round

Main freezes the implementation-contract object, ordered behavioral case list and binding list together by recording SHA-256 digests of their canonical JSON (sorted object keys, compact separators, UTF-8, preserve array order). Keep original payloads for comparison. An exemption uses empty case and binding lists with a recorded reason. Track each dispatch by owner, context, phase and contract revision. Each writable lease names its source root. Only a compatible reconciliation permits freezing. Start the numbered round at freeze. An approved next-round test replacement additionally requires the previous hash and exact scope under the failure attribution rule. A frozen decision authorizes implementation, never verification success. Coding receives only its contract, approved examples and production scope. Never pass independent tests, case artifacts or the other branch's workspace.

## 2. Implementation and independent authoring

Before writes Main records source identities including staged, unstaged and untracked inputs, protected dependencies and destination preimages (including absence). Normal authoring needs no runnable source copy. Keep separate contexts without inherited peer messages. Give Testing Logic only frozen contract, cases, bindings, identities, sanitized runner metadata and exact eligible paths under testing.md. Filter every embedded artifact too. Coding cannot inspect pending tests. Scope Git, searches and formatting to each lease. Prevent watchers, automatic discovery and builds from reading peer output. Defer necessary cross-scope checks until join, preserving required checks. Block unsafe interference.

### Placement and access

Choose placement from verified project convention before choosing isolation.

| Logic convention | Author lease | Join |
| --- | --- | --- |
| Compatible, e.g. colocated price.test.ts | Exact product paths shared with disjoint production lease | Verify direct changes in place, no transfer |
| Absent | Mirror final paths from unit-test-scope.md in an owned disposable test-only directory in the host private cache outside the repository | Transfer only verified tests to repository-root tests/ |
| Incompatible, ambiguous or undiscoverable, e.g. only .spec.ts or .test.jsx | Block affected work for resolution | No fallback |

A private directory contains only authorized tests, no source, Git metadata, dependencies, configuration or links. Joined defaults can establish a convention when verified. Pending files cannot. DOM authoring uses direct leased product paths after Coding.

Main verifies and records the strongest available level per phase for the chosen placement, including Coding. Apply identical read and write restrictions at every level.

- L1 `enforced` requires evidence that runtime controls enforce the scoped reads and writes through all tools including shell and indirect access. Either placement qualifies with proof.
- L2 `workspace` uses a separate test-only workspace with instructions. Runtime enforcement is unproven.
- L3 `instruction` uses shared files with instructions. Runtime enforcement is unproven.

Apply `.agents/rules/enforcement-and-reliability.md` for per-dispatch policy, role-private handoff directories, how an isolation level is established and how rules reach a child. Derive the level from policy and audit evidence, not from a child's statement.

Record level, runtime-enforced, workspace-separated, read-policy, write-scope, evidence and limitations in handoffs, phase reports and compact checkpoints. Surface actual levels and limitations in the final report. A cwd or write sandbox alone cannot prove read enforcement. Allow L2/L3 with explicit limitations. Block actual leaks, missing scope, or an unmet explicit enforcement requirement. Invalidate exposed evidence and route to review.

### Join

- Launch Coding `implement` and Testing Logic `unit-author` together. For exemption or valid reuse verify the checkpoint and omit unnecessary authoring. No shared config edits. Author may write contracted imports but never resolve them, execute tests, start a runner or inspect candidate behavior. Require matching infrastructure evidence, selectors, case-to-assertion mappings and expected values. Main checks changes including new files and freezes test hashes before execution. Prepared never counts as passed.
- Hold the first result until both are valid or exempt. Verify versions, digests, unchanged interface, protected inputs, bounded diffs and released child resources. For direct writes grant the author only eligible test preimages. Require an unchanged preimage immediately before each write (exclusive creation for new paths), stop on conflict and verify the resulting diff and frozen hashes at join. Reject drift, collisions, links and escapes. Preserve concurrent edits.
- For private placement Main reserves exact destinations and compares live preimages immediately before installing verified bytes without overwriting concurrent edits. Only authorized next-round replacements may replace the specified previous hash. Recheck hashes and unchanged production diff. Record any partial transfer and reconcile before proceeding. On every exit including pause or failure preserve verified evidence, mark unrecoverable work pending, release leases and remove only owned scratch resources.
- Accept implementation for one post-change plan only after join. Keep production diff and report separate from test changes. No Jira completion here.

### Format normalization

Format is a mechanical normalization of an accepted branch result, not a role decision. It runs once, at join, after both branches are valid and before the post-change Test Plan and any verification. It never runs after a verify pass is recorded.

| Situation | Action | Hash and evidence |
| --- | --- | --- |
| Authored test file or implementation fails only the project's formatter check | Main runs the project's configured formatter (`test-infrastructure.format-command`) on that exact file only | Record before and after SHA-256. The after hash replaces the frozen hash as the new freeze value. Case ids and the case count must be unchanged. Logic verification must run after this step, never reuse a pass from before it |
| Findings are lint rules other than format (unused symbol, rule violation) | Main does not edit | Return once to the owning author as a test-only correction with the exact findings. It is separate from the one `unit-author` per owner and contract revision, and it triggers no new post-change plan. If the corrected file still fails, treat the file as `tainted` and route it to Level 3 review |
| No formatter is configured or its command is unknown | Do nothing | Record `format-normalization: not-available` in limitations. Never guess a style or install a tool |
| After formatting the case count or ids differ, or the file no longer parses | Stop | Mark the branch `tainted`, preserve both versions and route through the normal failure path |
| A formatted file would be changed after a verify pass | Not allowed | The earlier pass becomes `stale` and all selected cases rerun |
| The requested fixer changes semantics (for example a lint `--fix` of unused code or rules) | Not allowed for Main | Only the configured formatter class (such as prettier) is permitted |

Run the formatter only on files inside an existing lease or an authored test file, never on frozen artifacts outside the project, config or shared files. Verify the diff touches only those files. Persist `format-normalization` on the unit checkpoint. The author is never given a shell to format its own file.

### Conditional comparison

Before writes Main records the reason and scope. Skip baseline execution for ordinary features, new functions and presentation. Require it for reproducible bug fixes, confirmed regressions, preservation refactors needing comparison or explicit before/after requests within this workflow. Quick fixes retain their own rules. Reuse matching verified evidence or secure reproducible original inputs before mutation, including dirty content. Prefer a bounded reconstruction and reserve a full disposable snapshot for genuine dependency needs. Never reset the live checkout, copy secrets or share writable outputs. Block a required comparison if original inputs cannot be verified.

After join and post-change planning, for selected logic cases only, dispatch at most one separate read-only Testing Logic `baseline` per accepted result when required evidence is missing. Use the original source in an isolated runner with the same frozen tests, selectors, command and verified environment. Verify hashes and clean owned resources. Record outcomes separately. Expected reproduction is evidence only and triggers no revision. A preservation pass is valid. A non-reproduced bug, missing symbol or setup failure cannot prove reproduction. Report unresolved required evidence as blocked for review. Never substitute baseline evidence for candidate verification. Conditional comparisons are extra to normal dispatch counts.

## 3. Verification

Run one post-change Test Plan on the accepted implementation. The conditional comparison in section 2 uses that same plan and does not change its route or add a unit type. Check the split-unit route 2x2 and browser decision in AGENTS.md. For mixed work launch separate Testing Logic children for read-only frozen `logic` and writable `ui-unit` together when runner outputs, caches, source reads and leases are independent. Otherwise serialize just these checks. Use the post-change impact assessment. In round 1 always run every selected unit case. In a revision round apply the revision rerun matrix below. For expensive targets retain only demonstrably equivalent evidence, rerun uncertain targets and block if required evidence cannot be obtained. Test-only corrections rerun affected tests without another post-change plan. Pin exact test selectors, isolate coverage output and prevent automatic snapshot updates. No browser execution here. Match each assertion to the expected outcome, not merely its ID or pass count. Verify all selected cases ran and protected hashes still match. Merge evidence for the same production state. Only then persist completion and pending browser targets through Scrum Master.

### Per-case evidence

A pinned runner command must report the identity of each executed case, using a verbose or JSON reporter. Record the reporter in `runner-metadata.command`. Derive `executed-case-ids` and statuses from that output, never from a total. A result with only a count is `unverified` and cannot satisfy a required phase. The Testing Logic `logic` handoff pins such a reporter.

### Main-run verification

For a frozen `logic` phase Main may run the pinned runner command itself instead of dispatching Testing Logic, but only when every condition holds: round 1 or a revision round whose rerun selection is already decided; the command is read-only and exactly the pinned one; test and production hashes match before and after; the reporter is JSON or verbose. Main extracts only `{case-id, status}` pairs and the exit code and never reads stack traces, assertion text or source.

| Outcome | Action |
| --- | --- |
| Every selected case passes, executed ids equal the frozen ids, hashes unchanged | Main records the phase as passed with the extracted pairs and the command |
| Any failure, timeout, missing or extra id, hash change, or an unparsable reporter | Main reads nothing further and dispatches Testing Logic `logic` (and diagnosis as usual). A Main run never counts as attribution |
| Any selected `ui-unit` case | Not eligible. These are authored and run by Testing Logic |

### Light logic path (no post-change plan)

Main may record a post-change plan reuse instead of dispatching Test Plan when every condition holds mechanically: Brain's `presentation-change` and `dom-interaction-change` are false for the key; the key is a first round with no revision; the contract has 1 to 3 interfaces and the frozen cases number at most 40; the logic checkpoint is prepared with no DOM targets; the implementation report shows `contract-conformance: matched`, no deviations in either the implementation report or the agent report (a command outside the handoff's list counts as a deviation and sends the key to the full path), and no known limitations beyond the contract's unspecified list; `public-contracts` is empty or names only interface ids of the frozen contract (a new export with no consumer outside the lease is not a boundary contract, and the search below proves there is none); and a repository search for each exported symbol outside the key's lease and test files returns zero results. Record the command and the counts.

| Outcome | Action |
| --- | --- |
| All conditions met | Record `post-plan-reuse`: route `logic`, `browser-decision: not-required` with the search command and count, unit phases `[logic]` |
| A symbol is found elsewhere, a deviation exists, or the contract changed after freeze | Dispatch the post-change Test Plan as usual |
| Revision round, `ui-unit`, or Brain's flags true | Not eligible |
| The earlier plan chose a route other than `logic` | Not eligible |

### Revision rerun matrix

Selection is mechanical, never an agent judgment. Main supplies the changed-file list (the diff between the previous accepted source identity and the current one, including staged, unstaged and untracked files) and the runner's related-test command in `runner-metadata`, for example `vitest related` or `jest --findRelatedTests`. The runner, not an agent, resolves which frozen tests depend on the changed files. Selection runs only against frozen test files whose hashes still match.

A passing case from an earlier round may be reused only when all hold: its test file hash is unchanged, the case passed with recorded evidence at a recorded source state, the runner did not select it, and none of the full-rerun triggers below fired. Otherwise run it.

| Revision | Unit tests to run |
| --- | --- |
| Production fix after a failure | Every previously failed case, every case without a recorded pass, and every case the runner selects as related to the changed files. |
| Brain-approved test-only correction | The corrected tests only. No post-change plan. |
| Contract or case revision | Re-authored IDs, plus the related set from the changed files. |
| Presentation only, direct-ui | Related DOM unit tests if any. No logic run. |
| Requirement change | Follow `replan`. Nothing is reused across a context-version change. |

Full-rerun triggers (run every selected case of the key): the runner has no related-test support, the changed-file list is unknown or incomplete, a change touches dependency manifests, lockfiles, runner or build configuration, setup files, global mocks, shared test utilities or environment, a case is `stale`, the contract version changed, or a prior pass has no recorded source state.

Failures from a case that passed at the original source are regressions of the revision. A failing case that the baseline comparison proves also failed at the original source is a pre-existing defect: record it as a follow-up and do not block the delta. Without that comparison evidence, treat it as a normal failure and send it to Level 3.

Browser targets follow the new post-change plan: the plan marks each target affected or unaffected with diff evidence, and a previously failed target is always rerun. Record every reused result with its reason. Limitation: runner dependency tracking cannot see dynamic imports, global side effects or shared state, which is why the triggers above fall back to a full rerun.

## 4. Branch coordination and recovery

| Event | Main action |
| --- | --- |
| One result ready, peer running | Validate and hold the result, freeze valid authored tests, keep the peer running. No premature join. |
| One side fails, blocks or is interrupted | Branches depend only on the frozen contract and cases, so one failure never stops the peer by itself. Apply the branch-failure table below. Continue only work whose declared inputs, authority, leases and isolation still hold. Otherwise stop dependent work and preserve the verified subset. |
| Both settle | Join only matching complete evidence, otherwise route blockers and failures to the required review. |
| Timeout or uncertain dispatch | Verify child and resource state. No duplicate start, blind retry or assumed completion. Apply the timeout and retry rules below. |
| External edit during either branch | Preserve the edit. Stop affected transfers, compare each relevant input and destination against its preimage. Classify it with the external-edit table below and reconcile stale evidence before any new lease. |
| Explicit pause | Stop new dispatch, capture recoverable branch artifacts and pending reviews before cleanup. For unjoined authoring without a durable artifact record `authoring: pending` before cleaning scratch space. Report paused only when the checkpoint holds recoverable content, never digests alone, and the existing Jira handoff is confirmed. |
| Abrupt interruption | Rebuild from the last durable milestone and current source using the resume matrix below. Never infer a pass or authorization from a file or hash alone. Missing evidence means pending. |

### Branch-failure table

| Event | Main action |
| --- | --- |
| Coding fails or blocks with no production source | Authoring continues and freezes its tests. The round ends without a join and goes to Brain review. No tests run. |
| Authoring fails or blocks | Coding continues and its production result is held. The item cannot complete. Brain decides at round end whether to re-author next round. |
| Both fail | End the round, keep the verified subset and send everything to Brain review. |
| Coding writes outside its lease | Stop Coding, preserve the diff and reject the out-of-scope part. Authoring continues. |
| Authoring reads a forbidden input (production source, JSX/TSX, raw config) | Mark the authored tests `tainted`. Discard them, keep production, and re-author next round with a fresh child. Never rerun a tainted test as evidence. |
| Authority or context-version changes during the round | Stop both branches and invalidate only affected artifacts. Follow targeted revalidation and replan. |

### Timeout and retry

- Main writes the timeout of each phase into its handoff. Defaults, adjustable per project: `unit-plan`/`reconcile`/`plan` 10 min, `unit-author` 20 min, `implement` 30 min, `logic`/`ui-unit` verification 10 min. A timeout on one branch never cancels its peer.
- Retry only after proven absence of side effects, within the 5-attempt limit of `AGENTS.md`.
- A timed-out writer is never restarted from scratch. Compare its lease against the recorded preimage. Unchanged means retry is allowed. Changed means record the branch `partial`, preserve the changes and continue with a fresh child from the preserved artifacts.
- A test run that times out counts as a failure and goes through `failure-attribution.md`. Rerun once only when classified as a runner infrastructure failure, never as a way to pass.

### External edits during a round

Main compares source identity at three points only: join, before verification and on resume. It does not watch continuously.

| Edit location | Main action |
| --- | --- |
| Inside the Coding lease | Keep the edit and never overwrite it. Mark the production result `stale` and re-verify it at join. |
| A frozen test file | Not agent drift. Accept it only when the user confirms it as a valid replacement, then record the new hash. Otherwise treat it as an integrity incident. |
| Outside both leases but a dependency of the tests | Mark prior verification evidence `stale` and rerun it at the verification step. |
| Config or runner | Rerun `runner-check` before any further execution. |
| Requirement or contract documents | Context-version changes. Follow `replan`. |

### Checkpoint milestones

An abrupt interruption leaves no chance to write a handoff, so two milestones are persisted while work runs. Both ride on a `progress-sync` Main already needs, such as the one that moves the owner to active before the production round, or the one that persists completion. They never add a Scrum Master dispatch of their own. Persist the freeze milestone with the next sync that happens anyway; until then an interrupted key restarts its preflight. Persist the join milestone with the next sync, no later than completion. If an interruption comes before the join milestone was persisted, resume from the freeze milestone and verify on-disk work by hash.

| Milestone | Persist on the owner checkpoint |
| --- | --- |
| After freeze of contract and cases | Recoverable contract, behavioral cases, bindings, `frozen-digests`, `execution-round`, `source-baseline`, `placement`. |
| After join | `joined: true`, `transfer` records, `protected-files` hashes, production result identity and verification state. |

There is deliberately no per-branch milestone. Production and test files are on disk, and a resumed run verifies their hashes against the frozen record. Child IDs, PIDs, ports, temporary paths and transcripts are never persisted.

### Resume matrix

On resume read the owner checkpoint, then compare it with current source before dispatching anything.

| Last durable state | Main action |
| --- | --- |
| No freeze milestone | Run preflight again from the start. Nothing is reusable. |
| Freeze, no join | Verify baseline and context-version. For each branch, reuse on-disk work only when the hashes it should have match the record and its leases and inputs are valid. Treat everything else as `pending` and dispatch only the missing branch. |
| Test files in the cache are gone or hash-mismatched | Authoring is `pending`. Re-author from the frozen cases in the checkpoint. |
| Join recorded, no verification result | Run verification again. Never infer a pass. |
| Verification evidence recorded | Reuse it only when test hashes, source state and runner still match, otherwise apply the revision rerun matrix. |
| Failure review pending | Keep the review pending. Dispatch no correction. |
| Source changed while offline | Apply the external-edits table. |

Use recoverable content or durable references alongside digests for contract, binding list, original cases, phase results and pending authorizations. For resumed writes verify ownership and source preimages including staged, unstaged and untracked files. Reuse a completed branch only when all relevant inputs and its result still match. Block if required original identities, independent inputs or mandatory comparison inputs are missing. No new local workflow state.

## 5. Attribution and recovery

- For all verification failures Main follows `.agents/rules/failure-attribution.md`. No correction, including test-only fixes, until mandatory Brain review at round end authorizes the next round. Combine that review with any round-end contract review.
- Never edit, replace or rebind a frozen contract or change expected outcomes within a round. Collect proposals with evidence and affected IDs. Finish independent work against the original contract. Mark impossible checks blocked without forcing incorrect code, joining mismatched results or claiming completion. Once both branches and feasible checks settle, Main sends the round summary and proposals to Brain for targeted revalidation before completion. No drift means normal verification and acceptance continue.
- If Brain directs contract or case revision, Main starts the next preflight for the same key with a new draft version. Invalidate only affected artifacts, preserve unaffected evidence, require complete reconciliation and freeze before the next round. Re-author affected tests only from approved independent inputs under section 2. A test-only repair never triggers post-change planning. A revised production result always triggers one new post-change plan.
- On interruption stop new dispatch per pause rules. On a branch failure preserve the independent branch if its inputs remain valid. Do not accept or close the item while a required result is missing. Track each branch separately. Preserve completed source and verified tests when safe. For unjoined tests without a recoverable artifact, record authoring as pending before cleaning scratch space. Have Scrum Master carry compact recoverable contract, cases, bindings, hashes and branch states in the existing owner checkpoint. Keep transcripts, raw handoffs, temporary paths and process state out of Jira. On resume verify approved context, identities, baseline, artifacts and current file hashes. Reuse valid results, dispatch only missing work, and reassess isolation per phase. Require runnable original source only for outstanding mandatory comparisons.

## 6. Lean lane

A shorter route for one pure module. It replaces the Coding `contract`, Test Plan `unit-plan` and `reconcile` dispatches and the post-change plan with mechanical steps in `.agents/tools/lean.sh`.

Use it only when all of these hold: the change is one new or existing module with its test file; no UI, DOM, provider, dependency or cross-module contract; the approved document states the signature in its first rule and lists its rules in a table whose codes are `E<n>`. Otherwise use the full path.

1. Brain analysis lists behavior gaps (compact answer). Main asks the user once; the answers are written into the document.
2. `lean.sh prepare` freezes the document and builds both handoffs from its rule table and example rows, verbatim. Main writes no spec text.
3. Dispatch Coding and Testing Logic together. Neither may read the other's file. Each answers in at most 8 lines.
4. `lean.sh join` formats, lints, typechecks, runs the tests and checks that every rule code has a test. Main reads its one-line verdict. A failure leaves the lane: use the attribution rules on the full path.
5. A fresh Brain child performs acceptance.

What this lane gives up: there is no independent case plan frozen before authoring, and no model check that the two handoffs agree beyond the shared verbatim text, typecheck and tests. A wrong document makes code and tests wrong together.

Commands, run from the control repository:

```sh
sh .agents/tools/lean.sh prepare <control-root> <out-dir> <project-root> <doc-rel> <module-rel> <test-rel>
sh .agents/tools/lean.sh join <out-dir>
```

`prepare` builds `<out-dir>/code/prompt.txt` and `<out-dir>/test/prompt.txt`; each child is told only to read its prompt file and follow it. `<out-dir>` belongs under `<control-root>/.claude/runtime/`. The Brain gap and acceptance dispatches name the absolute project root.
