# Test selection and placement for split-unit delivery

## Assess every changed behavior

Test Plan lists each requested behavior at unit-plan and reconciles every changed function and behavior against the bounded implementation diff at post-change planning. Record the behavior ID, source reference, applicable layers and evidence or an explicit reason per omission. Group private helpers under the observable behavior they support. An exported name or a short implementation alone never decides coverage. Main checks for missing decisions and returns incomplete plans to Test Plan.

| Observable outcome | Smallest relevant verification |
| --- | --- |
| Formatting, conversion, validation, business rules, mapping, local sorting, filtering or pagination | Logic via the callable contract |
| Store action or hook outcome independent of rendered elements | Logic if declared dependencies, providers and reset are controllable |
| Disabled state, click response, validation message, loading indicator or tab selection | UI unit against the rendered component after Coding |
| Static copy, paint, stacking, responsive layout, WebGL or browser download | Browser for the actual change, document why unit assertions add no evidence |
| Upload, login, drag and drop or remote query | Split independent transformations, rendered feedback and actual browser interaction by observable result |
| Behavior-preserving refactor | Reuse valid cases, verify affected behavior and record why new cases are unnecessary |

One requirement can span layers. State the distinct proof for each. For example, verify an invalid email through the validator, the displayed message through the DOM and the actual login journey in the browser only when in scope. Never replay the validator input matrix in the browser. Keep the slice browser gate and its existing budget.

For new independent business logic prefer a callable boundary when consistent with approved architecture. For existing inline logic use an existing public boundary or unambiguous observable behavior. Never refactor unrelated source or expose private helpers to satisfy a test. Pure presentation state belongs to DOM tests. If independent business rules cannot be tested under the contract, return a gap for full preflight. A UI-only claim cannot conceal new logic.

## Bound the cases

Use only requirements, approved examples, defined boundaries and errors, directly affected regressions or confirmed relevant historical defects. Select a minimal representative per distinct outcome and the relevant sides of specified boundaries. Merge redundant inputs. Never invent handling for unspecified nulls, types, rounding or errors. Escalate material ambiguity. Reconciliation can discover gaps but cannot rewrite independent outcomes. After freeze, use round-end review for changes.

Size the set to the documents, not to the input space. Every case cites one documented rule or acceptance criterion. Default to one case per rule, plus only the boundary sides the document specifies. Do not enumerate combinations or parameterize beyond the listed representatives, and write one test per case. A key needing more than two cases for one rule, or more than 30 cases in total, states the reason in the plan; Main returns a plan that omits it.

## Project files

Keep both unit types in working project source. Reuse established paths and naming when compatible with the role's read policy. Existing file reuse requires matching behavior and scope. If no convention exists use repository-root `tests/**/*.test.ts` or `tests/**/*.test.js`. Mirror the project-relative module hierarchy below `tests/`, dropping a leading `src/`. Preserve package directories. Use the project runner's supported TS or JS language. A TSX or JSX component can use a non-JSX rendering API in a .ts or .js test. Example for a mixed module:

- `src/features/order/price.ts` → `tests/features/order/price.test.ts`
- DOM coverage of the same module → `tests/features/order/price.ui.test.ts`

Use separate exact paths for concurrent writers. Never let logic roles read UI tests, even when the extension matches. Reject collisions, incompatible conventions or undiscoverable paths before granting a lease. Ask for a scoped resolution instead of moving files or widening read access. A temporary browser driver belongs in private scratch space unless durable E2E authoring was requested. Never use a cache-only copy as the delivered unit test.

For parallel logic authoring use exact direct leases under a verified convention. Only when absent, mirror the final paths in private test-only staging for Main to transfer at join. Only joined, verified paths can establish the convention on later runs. DOM tests use direct leases after Coding.
