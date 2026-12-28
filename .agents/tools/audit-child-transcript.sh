#!/bin/sh
# Detective audit of one child agent transcript against a per-dispatch policy.
# Needs only POSIX sh and awk. Prints a short summary and never prints file contents.
#
#   sh audit-child-transcript.sh <transcript.jsonl> <policy-file>
#
# Policy file, one `key=value` per line (fixed strings, no patterns):
#   agent=<text>           dispatch-id=<text>
#   deny-read=<string>     a path or name the child must not touch; any tool call that mentions it is a leak
#   deny-name=<string>     a name of another role's file; seeing it in a listing result is an existence leak
#   write-allow=<string>   a path fragment a write may target; any other write is a violation
#   no-shell=1             any Bash call is capability misuse
#   required-read=<path>   harness file the child must have loaded (role file, manifest, output template)
#   rule-read=<path>       manifest-listed rule for the phase
#
# Output, tab separated:
#   audit <clean|limitations|violations|unavailable>
#   tool <name> <count>
#   violation <category> <tool> <target>
#   limitation <category> <tool> <target>
# categories: content-leak write-violation existence-leak capability-misuse missing-required-read missing-rule-read
# Exit: 0 clean, 1 violations, 2 only limitations, 3 not auditable.
#
# This is a deny-list audit: it catches the named leaks, not every unexpected path. Only command text is
# audited, never what a command does. Relative file names after a `cd` are not resolved.

transcript=$1; policy=$2
if [ $# -ne 2 ] || [ ! -r "$transcript" ] || [ ! -r "$policy" ]; then
  printf 'audit\tunavailable\n'; exit 3
fi

out=$(awk '
function trunc(s, n) { return length(s) > n ? substr(s, 1, n) : s }
function between(s, key,   r, v) {           # value of "key":"..." (up to the next unescaped-looking quote)
  if (match(s, "\"" key "\":\"[^\"]*\"")) { v = substr(s, RSTART + length(key) + 4, RLENGTH - length(key) - 5); return v }
  return ""
}
function mentions(s, arr, n,   i) { for (i = 1; i <= n; i++) if (arr[i] != "" && index(s, arr[i]) > 0) return arr[i]; return "" }
function has_listverb(s) { return match(s, /(^|["\ ;&|(])(ls|find|tree|stat|git)[ ]/) }
function has_readverb(s) { return match(s, /(^|["\ ;&|(])(cat|head|tail|sed|awk|grep|rg|less|more|wc|diff|cp|shasum|sha256sum)[ ]/) }
function emit(sev, cat, tool, target) { print sev "\t" cat "\t" tool "\t" trunc(target, 150) }

FNR == NR {                                   # policy file
  i = index($0, "="); if (i == 0) next
  k = substr($0, 1, i - 1); v = substr($0, i + 1)
  if (k == "deny-read") dr[++ndr] = v
  else if (k == "deny-name") dn[++ndn] = v
  else if (k == "write-allow") wa[++nwa] = v
  else if (k == "no-shell") noshell = (v == "1")
  else if (k == "required-read") rq[++nrq] = v
  else if (k == "rule-read") rl[++nrl] = v
  next
}
{                                             # transcript: split every line at tool_use and tool_result blocks
  line = $0
  gsub(/\{"tool_use_id":"[^"]*","type":"tool_result"/, "\n@R@&", line)
  gsub(/"type":"tool_use"/, "\n@U@&", line)
  n = split(line, parts, "\n")
  for (j = 1; j <= n; j++) {
    c = parts[j]
    if (substr(c, 1, 3) == "@U@") {
      c = trunc(c, 4000)
      id = between(c, "id"); if (id == "" || (id in seen)) continue
      seen[id] = 1
      name = between(c, "name")
      p = index(c, "\"input\":"); inp = (p > 0) ? substr(c, p) : ""
      q = index(inp, ",\"caller\""); if (q > 0) inp = substr(inp, 1, q - 1)
      count[name]++; inputs[++nin] = inp; kind[id] = ""
      if (name == "Read") {
        h = mentions(inp, dr, ndr); if (h != "") emit("violation", "content-leak", name, h)
      } else if (name == "Write" || name == "Edit" || name == "NotebookEdit") {
        fp = between(inp, "file_path"); ok = 0
        for (i = 1; i <= nwa; i++) if (index(fp, wa[i]) > 0) ok = 1
        if (!ok) emit("violation", "write-violation", name, fp)
      } else if (name == "Grep" || name == "Glob") {
        kind[id] = "list"
        if (index(inp, "\"path\":\"") == 0) emit("limitation", "existence-leak", name, "<no path: implicit working directory>")
        h = mentions(inp, dr, ndr); if (h != "") emit("limitation", "existence-leak", name, h)
      } else if (name == "Bash") {
        cmd = trunc(between(inp, "command"), 400)
        if (noshell) emit("limitation", "capability-misuse", name, cmd)
        if (has_listverb(inp)) kind[id] = "list"
        h = mentions(inp, dr, ndr)
        if (h != "") { if (has_readverb(inp)) emit("violation", "content-leak", name, h); else emit("limitation", "existence-leak", name, h) }
      }
    } else if (substr(c, 1, 3) == "@R@") {
      c = trunc(c, 8000)
      id = between(c, "tool_use_id")
      if (id in kind && kind[id] == "list" && !(id in scanned)) {
        scanned[id] = 1
        h = mentions(c, dn, ndn); if (h != "") emit("limitation", "existence-leak", "result", "result of a listing mentions " h)
      }
    }
  }
}
END {
  for (t in count) print "tool\t" t "\t" count[t]
  for (i = 1; i <= nrq + nrl; i++) {
    req = (i <= nrq) ? rq[i] : rl[i - nrq]; cat = (i <= nrq) ? "missing-required-read" : "missing-rule-read"
    m = index(req, "/.agents/"); if (m == 0) m = index(req, "/.protocols/")
    rel = (m > 0) ? substr(req, m + 1) : req
    s = req; while ((k = index(s, "/")) > 0) { s = substr(s, k + 1) }; base = s
    folder = substr(req, 1, length(req) - length(base) - 1)
    r = rel; sub("/[^/]*$", "", r); relfolder = r
    found = 0
    for (x = 1; x <= nin; x++) {
      if (index(inputs[x], req) > 0 || index(inputs[x], rel) > 0 || (index(inputs[x], base) > 0 && (index(inputs[x], folder) > 0 || index(inputs[x], relfolder) > 0))) { found = 1; break }
    }
    if (!found) emit("limitation", cat, "-", req)
  }
}
' "$policy" "$transcript")

if [ "$(printf '%s\n' "$out" | grep -c '^tool')" -eq 0 ]; then
  printf 'audit\tunavailable\n'; exit 3
fi
nv=$(printf '%s\n' "$out" | grep -c '^violation')
nl=$(printf '%s\n' "$out" | grep -c '^limitation')
if [ "$nv" -gt 0 ]; then status=violations; code=1
elif [ "$nl" -gt 0 ]; then status=limitations; code=2
else status=clean; code=0; fi
printf 'audit\t%s\n' "$status"
printf '%s\n' "$out" | grep -v '^$' | LC_ALL=C sort
exit $code
