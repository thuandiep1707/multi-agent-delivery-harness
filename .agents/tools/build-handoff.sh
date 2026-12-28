#!/bin/sh
# Build one dispatch directory from a spec, so Main never hand-writes a handoff. POSIX sh + awk + git.
#   build-handoff.sh build <control-root> <role> <phase> <dispatch-id> <spec-file> <out-root>
#   build-handoff.sh check <dispatch-dir>
# Output <out-root>/<dispatch-id>/: handoff.yaml, inputs/ (copies, the only thing the child may read besides harness files),
#   source-set.txt, policy.spec (feed to dispatch-policy.sh begin), prompt.txt (from dispatch-prompt.md).
# Spec lines (key=value, repeat allowed): project-root project-name context-version key round objective source-set
#   format-command requirement input=<name>=<abs path> forbid command write failing-copy failure-id contract-version
# What it enforces, each learned from a trial: the SAME source set is used for every identity in this dispatch and recorded;
# source-state and evidence-digest are computed here, never typed; the format command is mandatory where code is written;
# Coding gets no test or case input, a Coding diagnosis gets the preserved failing copy, a Testing diagnosis gets none;
# inputs are copied and hashed so the child reads a private frozen copy; a forbidden path may not be an input.
die() { echo "build-handoff: $*" >&2; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
sv() { awk -F= -v k="$1" '$1==k{sub(/^[^=]*=/,""); print}' "$spec"; }
one() { sv "$1" | head -1; }
yq() { printf '"%s"' "$(printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g')"; }
mode=$1; shift
case $mode in
build)
  cr=$1; role=$2; phase=$3; did=$4; spec=$5; out=$6
  [ -n "$out" ] && [ -f "$spec" ] || die "usage: build <control-root> <role> <phase> <dispatch-id> <spec> <out-root>"
  grep -q "^    phases:" "$here/dispatch-roles.yaml" || die "dispatch-roles.yaml unreadable"
  awk -v r="$role" -v p="$phase" '/^  [a-z-]+:[ ]*$/{ir=($1==r":");ip=0;next} ir&&/^      [a-z-]+:[ ]*$/{if($1==p":")f=1} END{exit !f}' "$here/dispatch-roles.yaml" || die "unknown role/phase: $role $phase"
  pr=$(one project-root); [ -d "$pr" ] || die "project-root missing or not a directory"
  for k in project-name context-version key objective source-set; do [ -n "$(one $k)" ] || die "spec lacks $k"; done
  ss=$(one source-set); [ -f "$ss" ] || die "source-set file not found: $ss"
  round=$(one round); [ -n "$round" ] || round=1
  fmt=$(one format-command)
  case "$role:$phase" in coding:contract|coding:implement|testing-logic:unit-author|testing-logic:ui-unit)
    [ -n "$fmt" ] || die "format-command is mandatory for $role $phase (authors must follow the project formatter)";; esac
  case "$phase" in contract|diagnose|reconcile|unit-plan|plan|logic|baseline|analysis|revalidation|acceptance|failure-review)
    [ -z "$(sv write)" ] || die "phase $phase is read-only: remove write= lines from the spec";; esac
  # commands run in the dispatcher's directory, not the project: only an absolute program path is meaningful
  sv command | while IFS= read -r c; do
    first=${c%% *}
    case $first in
      /*) case $first in */eslint|*/eslint.cmd) echo "refused command: $c  (eslint run outside the project exits 0 and ignores the file; Main runs lint at join)" >&2; exit 3;; esac;;
      git) ;;
      *) echo "refused command: $c  (use an absolute program path such as <project>/node_modules/.bin/prettier and absolute file paths; relative or npx commands run in the wrong directory)" >&2; exit 3;;
    esac
    case $c in *" && "*|*";"*|*"|"*|*'$('*|*'`'*) echo "refused command: $c  (shell composition)" >&2; exit 3;; esac
  done || die "command refused (see above)"
  d=$out/$did; [ ! -e "$d" ] || die "dispatch directory exists: $d"
  mkdir -p "$d/inputs" || die "cannot create $d"
  # source identity, one set, computed once
  cp "$ss" "$d/inputs/source-set.txt"
  sh "$here/source-identity.sh" snapshot "$pr" "$d/inputs/source-set.txt" > "$d/.snapshot" || { rm -rf "$d"; die "source-identity failed"; }
  sid=$(awk -F'\t' '$1=="state"{print $2}' "$d/.snapshot")
  [ -n "$sid" ] || { rm -rf "$d"; die "no source state"; }
  # failure rules
  fc=$(one failing-copy)
  case "$role:$phase" in
    coding:diagnose) [ -n "$fc" ] && [ -f "$fc" ] && [ -n "$(one failure-id)" ] || { rm -rf "$d"; die "coding diagnose needs failing-copy (a preserved file) and failure-id"; } ;;
    testing-logic:diagnose) [ -z "$fc" ] || { rm -rf "$d"; die "testing diagnose must not receive production: drop failing-copy"; }
      [ -n "$(one failure-id)" ] || { rm -rf "$d"; die "testing diagnose needs failure-id"; } ;;
  esac
  : > "$d/.inputs"
  sv input | while IFS= read -r line; do
    n=${line%%=*}; f=${line#*=}
    [ -f "$f" ] || { echo "input not a file: $f" >&2; exit 3; }
    case "$role" in coding) case "$n$f" in *test*|*cases*|*Test*) echo "coding may not receive test or case input: $n" >&2; exit 3;; esac;; esac
    for fb in $(sv forbid); do case "$f" in "$fb"|"$fb"/*) echo "input $n sits under forbidden $fb" >&2; exit 3;; esac; done
    cp "$f" "$d/inputs/$n" && printf '%s\t%s\t%s\n' "$n" "$(git hash-object "$f")" "$f" >> "$d/.inputs"
  done || { rm -rf "$d"; die "input refused (see above)"; }
  if [ -n "$fc" ] && [ "$role:$phase" = "coding:diagnose" ]; then
    cp "$fc" "$d/inputs/failing-copy" && printf '%s\t%s\t%s\n' failing-copy "$(git hash-object "$fc")" "$fc" >> "$d/.inputs"
  fi
  ev=$(awk -F'\t' '{print $1 " " $2}' "$d/.inputs" | sort | { cat; echo "src $sid"; } | git hash-object --stdin | cut -c1-16)
  # handoff
  kind=verification-handoff; [ "$role" = coding ] && kind=issue-handoff
  { echo "kind: $kind"
    echo "operation: $( [ "$phase" = diagnose ] && echo diagnose || echo execute )"
    echo "working-project: $(yq "$(one project-name)")"
    echo "control-root: $(yq "$cr")"
    echo "context-version: $(yq "$(one context-version)")"
    echo "phase: $phase"
    echo "target-agent: $role"
    echo "dispatch-id: $did"
    echo "coding-execution-key: $(yq "$(one key)")"
    echo "execution-round: $round"
    [ -n "$(one contract-version)" ] && echo "contract-version: $(yq "$(one contract-version)")"
    echo "objective: $(yq "$(one objective)")"
    echo "format-command: $( [ -n "$fmt" ] && yq "$fmt" || echo null )"
    echo "source:"
    echo "  set-file: inputs/source-set.txt   # the one path set behind every src: value in this dispatch"
    echo "  state: $sid"
    echo "  set: [$(paste -sd, "$d/inputs/source-set.txt" | sed 's/,/, /g')]"
    if [ -n "$(one failure-id)" ]; then
      echo "failure-context:"
      echo "  failure-id: $(yq "$(one failure-id)")"
      echo "  source-state: $sid"
      echo "  evidence-digest: \"ev:$ev\"   # hash of the input list and source state below"
    fi
    echo "inputs:   # private frozen copies under $d/inputs; digest = git blob id of the original"
    awk -F'\t' '{printf "  - {name: \"%s\", path: \"inputs/%s\", sha256: \"%s\"}\n", $1,$1,$2}' "$d/.inputs"
    echo "requirements:   # inline, approved text; nothing else about the requirement is available to you"
    [ -n "$fmt" ] && echo "  - \"Style: the output of format-command is the only style. Do not choose quote style, indentation or import order yourself; do not write style rules from memory.\""
    sv requirement | awk '{gsub(/\\/,"\\\\"); gsub(/"/,"\\\""); printf "  - \"%s\"\n", $0}'
    if [ "$role" = brain ]; then
      echo "read-policy: \"Read the project documents, manifests, configuration and source that your manifest allows, plus the harness files named in your prompt. Never read paths under forbidden-paths.\""
    else
      echo "read-policy: \"Read only the files under inputs/ of this directory, the harness files named in your prompt, and the production paths listed under write-scope. Everything else is denied and logged.\""
    fi
    echo "write-scope: [$(sv write | awk '{printf "%s\"%s\"", (NR>1?", ":""), $0}')]"
    echo "commands: [$(sv command | awk '{printf "%s\"%s\"", (NR>1?", ":""), $0}')]"
    echo "forbidden-paths: [$(sv forbid | awk '{printf "%s\"%s\"", (NR>1?", ":""), $0}')]"
    echo "isolation: {level: null, role-private-dir: \"$d/inputs\", policy-ref: \"policy.spec\", limitations: []}"
    echo "status: ready"; } > "$d/handoff.yaml"
  # policy spec and prompt
  { echo "read=$d"; sv write | sed 's/^/write=/'; sv command | sed 's/^/command=/'; sv forbid | sed 's/^/forbid=/'
    sv read | sed 's/^/read=/'; } > "$d/policy.spec"
  rl=$(awk -v r="$role" -v p="$phase" '
    /^common-templates:/{s=$0; sub(/^[^\[]*\[/,"",s); sub(/\].*/,"",s); n=split(s,a,/, */); for(i=1;i<=n;i++) T[++nt]=a[i]; next}
    /^  [a-z-]+:[ ]*$/{ir=($1==r":");ip=0;next}
    ir&&/^    module:/{mod=$2;next}
    ir&&/^      [a-z-]+:[ ]*$/{ip=($1==p":");next}
    ir&&ip&&/^        templates:/{s=$0; sub(/^[^\[]*\[/,"",s); sub(/\].*/,"",s); n=split(s,a,/, */); for(i=1;i<=n;i++) T[++nt]=a[i]}
    ir&&ip&&/^        rules:/{s=$0; sub(/^[^\[]*\[/,"",s); sub(/\].*/,"",s); n=split(s,a,/, */); for(i=1;i<=n;i++) R[++nr]=a[i]}
    END{printf "%s\n", mod; for(i=1;i<=nt;i++) printf "T %s\n", T[i]; for(i=1;i<=nr;i++) printf "R %s\n", R[i]}' "$here/dispatch-roles.yaml")
  mod=$(echo "$rl" | head -1)
  tl=$(echo "$rl" | awk -v c="$cr" '$1=="T"{printf "   - %s/%s\n", c, $2}'); rls=$(echo "$rl" | awk -v c="$cr" '$1=="R"{printf "   - %s/%s\n", c, $2}')
  shell_text="none (do not use shell)"; [ -n "$(sv command)" ] && shell_text="the exact commands in the commands list of your handoff, nothing else"
  TL="$tl" RLS="$rls" ROLE="$role" PHASE="$phase" DID="$did" CR="$cr" MOD="$mod" HO="$d/handoff.yaml" ST="$shell_text" awk '
    /^<!--/{next}
    { gsub(/\{role\}/,ENVIRON["ROLE"]); gsub(/\{phase\}/,ENVIRON["PHASE"]); gsub(/\{dispatch_id\}/,ENVIRON["DID"])
      gsub(/\{control_root\}/,ENVIRON["CR"]); gsub(/\{module\}/,ENVIRON["MOD"]); gsub(/\{handoff\}/,ENVIRON["HO"]); gsub(/\{shell_text\}/,ENVIRON["ST"])
      if ($0 == "{templates}") { print ENVIRON["TL"]; next }
      if ($0 == "{rules}") { print ENVIRON["RLS"]; next }
      print }' "$here/dispatch-prompt.md" > "$d/prompt.txt"
  [ -s "$d/prompt.txt" ] && ! grep -q '{[a-z_]*}' "$d/prompt.txt" || { echo "prompt not built cleanly (see $d/prompt.txt)" >&2; }
  rm -f "$d/.snapshot"
  echo "built $d"; echo "source-state=$sid inputs=$(wc -l < "$d/.inputs" | tr -d ' ') evidence=ev:$ev"
  rm -f "$d/.inputs"
  ;;
check)
  d=$1; h=$d/handoff.yaml; bad=0
  [ -f "$h" ] || die "no handoff.yaml in $d"
  for f in handoff.yaml inputs/source-set.txt policy.spec prompt.txt; do [ -f "$d/$f" ] || { echo "missing $f"; bad=1; }; done
  grep -q '{[a-z_]*}' "$d/prompt.txt" 2>/dev/null && { echo "prompt has unfilled placeholder"; bad=1; }
  grep -q '<[a-z-]*>' "$h" && { echo "handoff has template placeholder"; bad=1; }
  awk '/^  - \{name:/{ n=$0; sub(/.*name: "/,"",n); sub(/".*/,"",n); s=$0; sub(/.*sha256: "/,"",s); sub(/".*/,"",s); print n "\t" s }' "$h" | while IFS='	' read -r n s; do
    [ -f "$d/inputs/$n" ] || { echo "input missing: $n"; exit 1; }
    [ "$(git hash-object "$d/inputs/$n")" = "$s" ] || { echo "input changed since build: $n"; exit 1; }
  done || bad=1
  ph=$(sed -n 's/^phase: //p' "$h"); tg=$(sed -n 's/^target-agent: //p' "$h")
  case "$tg:$ph" in coding:contract|coding:implement|testing-logic:unit-author|testing-logic:ui-unit) grep -q '^format-command: null' "$h" && { echo "format-command null for $tg $ph"; bad=1; };; esac
  [ "$tg" = coding ] && ls "$d/inputs" | grep -v '^source-set.txt$' | grep -qi 'test\|cases' && { echo "coding handoff holds a test or case input"; bad=1; }
  if [ "$bad" = 0 ]; then echo "handoff ok: $d"; else exit 1; fi
  ;;
*) die "usage: build|check" ;;
esac
