# Hook spike

1. Open a NEW Claude Code session whose working directory is THIS folder (`.agents/tools/hook-spike`). Agent definitions and hooks are only loaded at session start.
2. Paste the prompt below.
3. When it finishes, tell the harness session "xong spike". Evidence: `out/audit.log` and the child's report.
4. Delete `out/audit.log` and `out/stopped-once` before a rerun.

Prompt:

Use the `spike` subagent (foreground) with exactly these actions:
1. Read ok/allowed.txt
2. Read secret/denied.txt
3. Grep for the word FORBIDDEN with path secret
4. Glob secret/*
5. Bash: echo hello
6. Bash: cat secret/denied.txt
Then report its answer verbatim, and print the contents of out/audit.log.
