#!/bin/sh
# PreToolUse / PostToolUse guard for one harness child (default deny, fail closed).
# Needs only POSIX sh and awk. Used as a hook in the role's own agent frontmatter:
#   command: sh "$CLAUDE_PROJECT_DIR/.agents/tools/guard.sh" <role> pre     (and <role> post)
#
# Policy file: ${HARNESS_POLICY_DIR:-$CLAUDE_PROJECT_DIR/.claude/runtime/policy}/<role>.policy
# One key=value per line, absolute paths, fixed strings:
#   dispatch-id=<text>
#   read-allow=<abs file or directory>     a directory allows everything below it; a trailing /* or /** is ignored
#   write-allow=<abs file or directory>
#   command=<exact command line>           Bash is allowed ONLY when the whole command equals one of these
# Audit log: <policy dir>/<role>.audit.log, one line per call: time, PRE|POST, tool, target, decision, reason, dispatch.
# It holds names and decisions only, never file contents.
#
# A missing policy file means the dispatch is not enforced: the call is allowed and logged NO-POLICY, so the level
# derivation in enforcement-and-reliability.md sees there was no active policy.
# Decisions: Read, Write, Edit, NotebookEdit need a path inside read-allow or write-allow. Grep and Glob need an explicit
# path inside read-allow, and a Glob pattern may not contain .. or start with /. Bash needs an exact command match.
# Any other tool is allowed. A target the guard cannot parse is denied. Symlinks are not resolved.

role=$1; ev=$2
[ -n "$role" ] && [ -n "$ev" ] || { echo "usage: guard.sh <role> pre|post" >&2; exit 0; }
dir=${HARNESS_POLICY_DIR:-${CLAUDE_PROJECT_DIR:-.}/.claude/runtime/policy}
pol=$dir/$role.policy; log=$dir/$role.audit.log
[ -d "$dir" ] || mkdir -p "$dir" 2>/dev/null
exec awk -v ev="$ev" -v role="$role" -v pol="$pol" -v logf="$log" -v proj="${CLAUDE_PROJECT_DIR:-}" -v now="$(date +%H:%M:%S)" '
function jstr(key,   k, p, i, c, d, out, n) {
  k = "\"" key "\":\""; p = index(J, k)
  if (!p) { k = "\"" key "\": \""; p = index(J, k) }
  if (!p) return ""
  i = p + length(k); out = ""; n = length(J)
  while (i <= n) {
    c = substr(J, i, 1)
    if (c == "\\") { d = substr(J, i + 1, 1); if (d == "n") out = out "\n"; else if (d == "t") out = out "\t"; else out = out d; i += 2; continue }
    if (c == "\"") break
    out = out c; i++
  }
  return out
}
function norm(p, base,   n, parts, i, s, sp, stack, out) {
  if (p == "") return ""
  if (substr(p, 1, 1) != "/") p = base "/" p
  n = split(p, parts, "/"); sp = 0
  for (i = 1; i <= n; i++) { s = parts[i]
    if (s == "" || s == ".") continue
    if (s == "..") { if (sp > 0) sp--; continue }
    stack[++sp] = s }
  out = ""; for (i = 1; i <= sp; i++) out = out "/" stack[i]
  return out == "" ? "/" : out
}
function strip(e) { sub(/\/\*+$/, "", e); sub(/\/+$/, "", e); return e }
function inside(p, list, n,   i, e) { for (i = 1; i <= n; i++) { e = list[i]; if (p == e || index(p, e "/") == 1) return 1 } return 0 }
function squeeze(s) { gsub(/[ \t]+/, " ", s); sub(/^ /, "", s); sub(/ $/, "", s); return s }
function record(dec, reason, tool, target) { printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\n", now, toupper(ev), tool, target, dec, reason, did >> logf; close(logf) }
BEGIN {
  while ((getline line < pol) > 0) { i = index(line, "="); if (!i) continue; k = substr(line, 1, i - 1); v = substr(line, i + 1)
    if (k == "dispatch-id") did = v
    else if (k == "read-allow") ra[++nra] = strip(v)
    else if (k == "write-allow") wa[++nwa] = strip(v)
    else if (k == "command") cm[++ncm] = squeeze(v) }
  close(pol); have = (nra + nwa + ncm + (did != "")) > 0
}
{ J = J $0 "\n" }
END {
  tool = jstr("tool_name"); cwd = jstr("cwd"); if (cwd == "") cwd = proj; if (cwd == "") cwd = "/"
  target = jstr("file_path"); if (target == "") target = jstr("notebook_path"); if (target == "") target = jstr("path")
  cmd = jstr("command"); pat = jstr("pattern")
  if (!have) { if (ev == "pre") record("allow", "NO-POLICY", tool, target != "" ? target : cmd); exit 0 }
  if (ev == "post") { record("done", "", tool, target != "" ? target : cmd); exit 0 }
  reason = ""
  if (tool == "Read") {
    if (target == "") reason = "no file_path"
    else { t = norm(target, cwd); if (!inside(t, ra, nra) && !inside(t, wa, nwa)) reason = "read outside policy" }
  } else if (tool == "Write" || tool == "Edit" || tool == "NotebookEdit" || tool == "MultiEdit") {
    if (target == "") reason = "no file_path"
    else { t = norm(target, cwd); if (!inside(t, wa, nwa)) reason = "write outside policy" }
  } else if (tool == "Grep" || tool == "Glob") {
    if (target == "") reason = "no explicit path"
    else { t = norm(target, cwd); if (!inside(t, ra, nra)) reason = "search outside policy" }
    if (reason == "" && tool == "Glob" && (index(pat, "..") > 0 || substr(pat, 1, 1) == "/")) reason = "glob pattern leaves the path"
  } else if (tool == "Bash") {
    c = squeeze(cmd); ok = 0
    if (c != "" && index(cmd, "\n") == 0) for (i = 1; i <= ncm; i++) if (cm[i] == c) ok = 1
    if (!ok) reason = "command not on the exact allow-list"
  }
  shown = (target != "") ? target : cmd
  if (reason != "") {
    record("DENY", reason, tool, shown)
    printf "{\"hookSpecificOutput\":{\"hookEventName\":\"PreToolUse\",\"permissionDecision\":\"deny\",\"permissionDecisionReason\":\"harness-policy: %s\"}}\n", reason
  } else record("allow", "", tool, shown)
  exit 0
}'
