# Manual Visual Capture

Internal manual capability. Do not expose this package as a user-facing `$` workflow.

## Purpose

Produce every image in the manual from a reviewable **shot list**, with one method per kind of step, so visuals are consistent, safe to publish, and can be reproduced when the product changes.

## Shot list

Write one entry per image (protocol: `.protocols/manual-shot-list.yaml`) while authoring the chapter. An image without a shot-list entry does not go into the manual.

- Describe each shot by its **meaning** (what the reader must recognise) plus `required-visible`, not by expected literals: work-item counts, status words, target ids, and panel names come from the real run. Record the labels actually observed and the product/tool version.
- Mark `applicability: conditional` for a state that may not occur (a permission dialog, an error). If it does not occur, the shot ends as `not-observed` with the reason; that is not a failure and is never forced.
- The shot list is the single source for the gallery, the counters (shots, unique files, placements, variants, superseded) and the `capture-summary` in the package. Never count by hand.
- Keep the current state separate from history: `current-note` is replaced, `history` is appended with time and `superseded-by`.

## Choose the method by step kind

| Step kind | Method | Output |
| --- | --- | --- |
| Typing a command and reading the agent's reply (CLI, chat) | **Transcript frame**: a fenced block ```` ```terminal title="Codex" ```` or ```` ```chat title="Claude Code" ```` holding a real, redacted transcript; the publisher renders it as a dark window. A transcript not taken from a real run is captioned "Ví dụ minh họa" in the line above it | Text in the document (searchable, editable); no image |
| Web application UI | **Browser capture**: Playwright or the runtime's browser, fixed viewport 1440×900, demo account | PNG |
| Desktop app or terminal UI (Codex app, Claude desktop, IDE, permission dialogs, connector setup) | **Desktop capture** through computer use; the user performs actions the agent may not (see below) | PNG |
| Long flow (delivery, pause/resume) | **Step sequence**: 3–5 numbered stills; for CLI, a scripted VHS `.tape` exporting frames | PNG ①②③ |
| Architecture, flow, data model | **Diagram**: Mermaid source rendered with role colors from the brand profile (`npx -y @mermaid-js/mermaid-cli` when the user approved it), 2× scale | PNG + `.mmd` source |

Published documents (`.docx`, `.pdf`) cannot play animation. Never put a GIF in them; use a step sequence.

## Preflight (once, before the first capture)

- Probe each surface the shot list needs: can the agent drive it (browser, desktop app via computer use) or does it need the user? A denied surface becomes capture-assist from the start; never work around a refusal with other screenshot or scripting APIs.
- Check what each shot depends on: demo project and account identity, connector → site → project resolved exactly, design references, browser and runtime permissions.
- Gather every missing decision into one question round.

## Capture checkpoints (milestone assist)

When the user captures, or a live state must be caught:

1. Before dispatching the task that produces the state, tell the user the shot id, which window/chat to open and which area must be visible; wait until they say they are ready.
2. Run exactly the bounded task. Do not stretch it (sleeps, fake work) to keep it "running".
3. Wait for the image at the checkpoint before any action that would destroy that state; outside checkpoints, keep doing independent work.
4. Validate the image (required elements visible, privacy) before moving on.

A capture wait is not a product pause: it creates no Jira handoff.

## Faithful capture

- Never create a state only to photograph it: no forced errors, no granted or revoked permissions, no re-run of a task with side effects (Jira mutation, design generation, coding, UI gate).
- A state missed at its moment may be shown again only as `historical-replay` (caption says it is a review, e.g. "Xem lại câu hỏi đã trả lời"), or captured from a separately approved `supplemental-run`. Never caption it as the original moment.
- `evidence-scope` states what the image proves and nothing more: a settings dialog with **Save** visible proves the content shown, not that it was saved; a finished-task list proves history, not a live run.
- Ingest immediately: save each cleaned image to the durable source location with its source id, SHA-256, time and role/task context as soon as it is processed, not at the end of the run.

## What the agent may and may not do during capture

- May: take screenshots, drive web pages in its own browser, click in apps the user granted, run demo commands.
- May not: type passwords or tokens, sign in on the user's behalf, approve permission or OAuth prompts, operate production data. Terminals and IDEs are often click-only for computer use.
- For anything in the second list, return `needs-capture-assist` with the shot ids and exact instructions ("Mở Codex, gõ `$frontend-planning …`, chờ đến khi bảng Jira hiện ra rồi báo lại"). Capture after the user confirms.

## Demo environment

Prefer a dedicated demo: a demo product repository, a demo Jira project with fake data, demo accounts. Record the demo identity (names only, no secrets) in the shot list. Without one, every frame needs full redaction review.

## Post-processing (every image)

Preserve the UI: layout, proportions, text, colors, icons, controls, spacing. Edits are mechanical (crop, redact, stack); never redesign or "clean up" an interface.

1. **Crop** to the area the step is about plus enough context to find it. Target width 1440 px source, placed at ≤ 16 cm. A chat excerpt (Codex, Claude) always keeps the app's own composer/input so the reader recognises the app: when the content is far from the composer, crop both regions of the **same** screenshot and stack them vertically. A composer from a different screenshot is application context only; record `input-from-matching-capture: false` and never infer state, model, or timing from it. Do not keep a private sidebar just to identify the app.
2. **Redact** with solid `#1F2937` boxes (no blur): tokens, keys, emails, personal names, avatars, bookmarks, real Jira keys and URLs of private projects, file paths with user names, IP addresses. Redact before the image goes into any preview, contact sheet, or external tool. OCR and regex help but do not prove an image is clean: look at every final image. A regex false positive is recorded as benign, not "fixed" by editing real text.
3. **No marks in the image** for provenance: no "AI", "demo", footer or watermark. Provenance lives in the shot list (`fidelity`, `authorized-edits`, `evidence-for-execution`).
4. **AI image editing** only with a stated reason and user approval to change content; send only already-redacted references; reject any output that changes text, fonts, controls or proportions and go back to crop or capture-assist. AI output is `fidelity: ai-illustration`, `evidence-for-execution: false`, stored apart from real captures.
5. Pick one canonical file per shot; superseded files leave the gallery but keep provenance.
6. **Annotate** with the brand `primaryStrong` color: rounded rectangle around the target, numbered badges ①②③ matching the step numbers. No arrows across the whole image, no free-hand marks.
7. **Name** `assets/<NN-chapter-slug>/<NN>-<short-description>.png`, lowercase, hyphenated.
8. **Describe**: alt text (what is shown) and caption (why it matters) in the chapter.

Never save an unredacted capture inside the working project or the output path. Keep raw captures only in a temporary scratch location and delete them after post-processing; never delete the user's own original files. Cleaned captures, the shot list and any capture playbook are durable artifacts (see the `$user-manual` workflow) and never live only in a temporary folder.

## Runtime resources

Dev servers, browsers, and recorders started for capture are owned runtime resources: register, stop, and verify them per `.agents/rules/runtime-resource-lifecycle.md` before returning.
