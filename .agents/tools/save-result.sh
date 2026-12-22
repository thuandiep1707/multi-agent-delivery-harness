#!/bin/sh
# Save a child's final answer verbatim, so Main never retypes an artifact. POSIX sh + awk + git.
#   save-result.sh <child-transcript.jsonl> <dest-dir> <name>
# Takes the LAST assistant text block of the transcript, writes the whole text to <dest>/<name>.md and every ```yaml fence
# to <dest>/<name>.<n>.<kind>.yaml (kind = its first `kind:` line, else `part`). Prints one line per file with its git blob id.
# It decodes JSON string escapes (\n \t \" \\ \/ \uXXXX) and nothing else; it does not interpret the YAML.
die() { echo "save-result: $*" >&2; exit 2; }
t=$1; d=$2; n=$3
[ -f "$t" ] && [ -n "$n" ] || die "usage: save-result.sh <transcript.jsonl> <dest-dir> <name>"
mkdir -p "$d" || die "cannot create $d"
awk '
function hexv(h,  i, c, v) { v = 0; for (i = 1; i <= length(h); i++) { c = index("0123456789abcdef", tolower(substr(h, i, 1))) - 1; if (c < 0) return -1; v = v * 16 + c } return v }
function utf8(cp) {
  if (cp < 128) return sprintf("%c", cp)
  if (cp < 2048) return sprintf("%c%c", 192 + int(cp / 64), 128 + cp % 64)
  return sprintf("%c%c%c", 224 + int(cp / 4096), 128 + int(cp / 64) % 64, 128 + cp % 64)
}
/"role":"assistant"/ && /"type":"text","text":"/ { last = $0 }
END {
  if (last == "") exit 3
  i = 0; k = "\"type\":\"text\",\"text\":\""
  # last text block on that line
  p = 0; q = 0
  while ((q = index(substr(last, p + 1), k)) > 0) p = p + q
  if (p == 0) exit 3
  s = substr(last, p + length(k)); out = ""; n = length(s)
  for (i = 1; i <= n; i++) {
    c = substr(s, i, 1)
    if (c == "\"") break
    if (c == "\\") { e = substr(s, i + 1, 1); i++
      if (e == "n") out = out "\n"; else if (e == "t") out = out "\t"; else if (e == "r") ; 
      else if (e == "u") { v = hexv(substr(s, i + 1, 4)); if (v >= 0) out = out utf8(v); i += 4 }
      else out = out e
    } else out = out c
  }
  printf "%s", out
}' "$t" > "$d/$n.md" || die "no assistant text block found in $t"
[ -s "$d/$n.md" ] || die "empty result"
awk -v d="$d" -v n="$n" '
function flush() { if (buf == "") return; f = d "/" n "." (++c) "." kind ".yaml"; printf "%s", buf > f; close(f); print f; buf = ""; kind = "part" }
BEGIN { kind = "part"; infence = 0 }
/^```yaml[ ]*$/ { infence = 1; buf = ""; kind = "part"; next }
/^```[ ]*$/ { if (infence) { infence = 0; flush() } next }
infence { if (buf == "" && $0 ~ /^kind:/) { kind = $2 } buf = buf $0 "\n" }' "$d/$n.md" | while IFS= read -r f; do printf '%s  %s\n' "$(git hash-object "$f")" "$f"; done
printf '%s  %s\n' "$(git hash-object "$d/$n.md")" "$d/$n.md"
