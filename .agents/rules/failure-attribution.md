# Split-unit failure attribution

Main applies this rule to verification failures for the existing owning Coding key, including DOM and browser failures. Keep one Coding child at most. A failure report, mutual agreement or confidence score never authorizes a correction. A demonstrated expected baseline failure in a separate post-join comparison is historical evidence only. Preflight contract gaps follow the separate preflight rule.

## Level 1 — Preserve and check evidence

Stop changes to affected artifacts, reconcile leases and let independent checks finish where still valid. Preserve the failing production state, test files and hashes, command, sanitized observations, contract and case digests, target IDs, owning keys and execution round. For direct-ui use the frozen scope digest in place of the absent contract revision and case digests. Never relax diagnosis or Brain review. Bind the shared evidence digest to the owner, failure ID, context and contract versions, execution round, source identity and immutable evidence references using the same canonical JSON SHA-256 convention as the contract freeze. Pass the digest, never the unfiltered bundle, to the diagnosing parties. For browser failures inspect both required screenshots under AGENTS.md before routing. A missing screenshot is a limitation, never invented evidence.

Main compares structured identities, runner status, execution counts and hashes without reading implementation or deciding business correctness. Mark missing execution, skipped cases or stale versions incomplete. Mark unexpected test drift as an integrity incident, never bless a replacement hash. Record proven runner failures as infrastructure blockers. Clear mechanical evidence can bypass Level 2 only on first occurrence. Send every failure to Level 3, including apparent test-only errors. A failed phase cannot pass or close the item while review is pending.

## Level 2 — Independent diagnosis

For unresolved attribution, dispatch fresh read-only Coding and the owning testing role together after the original writers finish. Use operation `diagnose` on the original phase-specific handoffs with identical failure identity and distinct filtered evidence. Never inherit prior chats, exchange opinions, expose the other report or broaden file access. Supply no write lease. Use existing role profiles. For multiple owners handle one key at a time.

- Coding compares approved requirements via allowed Jira context, frozen interface and bounded production source with sanitized actual behavior. No independent cases, assertions or test files.
- Testing Logic compares approved cases and contract with the actual assertion, setup, mocks and sanitized result. Keep the logic test-only boundary. For DOM or browser diagnosis give the corresponding testing role only its own test files, approved targets and rendered evidence. Do not pass production source or implementation reports during diagnosis.

Return one failure-diagnosis and agent-report per side. No edits, reruns, new test planning, Jira mutations or self-assigned fixes. Check that sources and digests remain unchanged and release resources. Record missing, stale or conflicting reports as uncertainty. Never infer the other party is at fault by elimination. Do not rerun diagnosis for an unchanged failure in the same round.

## Level 3 — Mandatory Brain decision at round end

Once feasible checks settle, Main batches failures and contract proposals for Brain targeted revalidation, even if both diagnoses agree. Include original evidence, approved requirement references, both artifacts and reports where available, and prior decisions. Brain independently checks primary evidence against approved behavior. It may inspect bounded production and test source. Require an explicit decision per failure in analysis-package.failure-review. The decision is neither a pass nor acceptance. Missing, inconclusive, stale or mismatched decisions block correction. Preserve the review state through Scrum Master on pause, blockage or revision. Never persist raw logs, private deliberation or scratch paths.

## Next round only

Main validates identity, round, source and digests against Brain's decision and current files. Only after round closure and a matching decision may Main grant a new bounded lease. No implementation, harness, mock, driver, assertion or expectation changes during diagnosis or in the failed round. Use the same owner and increment execution-round. Apply the normal freeze and join checks to the new round, reusing only evidence with matching identities. No failure decision waives a frozen file restriction outside the exact correction lease. Keep contract-version stable unless the approved contract or case set changes.

- Production correction requires Scrum Master progress-sync confirming the same key's revision before Coding. Reuse frozen tests. Run one post-change plan per newly accepted implementation.
- Test correction requires the exact Brain-approved test IDs, paths, previous hash and reason. Only the assigned testing role may replace a proven erroneous translation. Record old and new hashes. Exception to ordinary transfer only for approved replacements: compare the live file with the authorized previous hash before replacing, reject concurrent edits and refreeze the new test before execution. For logic use approved cases without execution during authoring. Refresh affected required comparisons separately before candidate verification. Preserve expected outcomes. Test changes alone never restart post-change planning.
- For both, require separate scopes and isolated contexts. Send each role only its correction scope. Any incompatible decisions on the same artifact block dispatch pending Brain reconciliation. For case, contract or authority changes, follow targeted revalidation and affected replan as needed, then repeat complete preflight and freeze. Never silently change a requirement.
- For environment, incomplete or integrity issues, keep the gate blocked until verified resolution. Only a Brain-directed repeat on valid unchanged inputs may rerun verification without edits in a new round. Never downgrade required checks.

Track recurrence by owner, approved behavior and failing condition across renames. Repeated failure after correction requires Level 2 and fresh Brain review. If the same proposed correction failed and no new evidence supports a different action, persist a blocker instead of dispatching another loop. On resume reuse only matching reviewed evidence and never replay a consumed authorization.
