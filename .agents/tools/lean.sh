#!/bin/sh
# Lean lane helper (parallel-unit-delivery.md section 6). No model tokens: everything here is mechanical.
#   lean.sh prepare <control-root> <out-dir> <project-root> <doc-rel> <module-rel> <test-rel>
#   lean.sh join    <out-dir>
set -eu
die() { echo "lean: $*" >&2; exit 1; }
cmd=${1:?usage}; shift
case $cmd in
prepare)
  c=$1; out=$2; p=$3; doc=$4; mod=$5; tst=$6
  [ -f "$p/$doc" ] || die "no document $p/$doc"
  mkdir -p "$out"; printf '%s\n%s\n%s\n' "$doc" "$mod" "$tst" > "$out/set.txt"
  cp "$p/$doc" "$out/doc-frozen.md"
  { printf 'control=%s\nproject=%s\ndoc=%s\nmodule=%s\ntest=%s\ndocblob=%s\n' "$c" "$p" "$doc" "$mod" "$tst" "$(git hash-object "$p/$doc")"; } > "$out/lean.env"
  # the document's table rows and out-of-scope bullets, verbatim, are the whole contract for both children
  req=$(awk '/^\|/ && !/^\| *-/ && !/^\| *Mã *\|/ {sub(/^\| */,""); sub(/ *\|$/,""); print "requirement=" $0} /^- / {print "requirement=out of scope: " substr($0,3)}' "$out/doc-frozen.md")
  [ -n "$req" ] || die "document has no rule table: the lean lane does not apply"
  base() { printf 'project-root=%s\nproject-name=%s\ncontext-version=1\nkey=LEAN\nround=1\nsource-set=%s\nformat-command=%s/node_modules/.bin/prettier --write\nforbid=%s/.analysis\nforbid=%s/.docs\n' "$p" "$(basename "$p")" "$out/set.txt" "$p" "$p" "$p"; printf 'requirement=Project root is %s. Work only under it; every path below is relative to it.\n' "$p"; printf '%s\n' "$req"; }
  { base; printf 'objective=Lean lane implementation: implement the rules exactly as written in the requirement lines. There is no contract and no plan; the signature is the one in the first rule. Format the file.\nrequirement=File %s, named export. Final answer at most 8 lines: status, changed file, deviations, doc gaps. No report YAML.\nwrite=%s/%s\ncommand=%s/node_modules/.bin/prettier --write %s/%s\nforbid=%s/%s\n' "$mod" "$p" "$mod" "$p" "$p" "$mod" "$p" "$tst"; } > "$out/code.spec"
  { base; printf 'objective=Lean lane test authoring: derive the cases from the requirement lines and write the test file only. Do not run anything and never read the implementation.\nrequirement=Test file %s, vitest, named import from the sibling module %s. Every it() name starts with the rule code it checks; cover every rule code and every approved example row, plus the boundary of each rule. Final answer at most 8 lines: status, case count, doc gaps. No report YAML.\nwrite=%s/%s\nforbid=%s/%s\n' "$tst" "$mod" "$p" "$tst" "$p" "$mod"; } > "$out/test.spec"
  for x in code:coding:implement test:testing-logic:unit-author; do
    n=${x%%:*}; rest=${x#*:}; role=${rest%%:*}; ph=${rest#*:}
    sh "$c/.agents/tools/build-handoff.sh" build "$c" "$role" "$ph" "$n" "$out/$n.spec" "$out" >/dev/null || die "build $n"
    sh "$c/.agents/tools/dispatch-policy.sh" begin "$c" "$role" "$ph" "$n" "$out/$n/policy.spec" >/dev/null || die "policy $n"
  done
  echo "prepared: $out/code/prompt.txt $out/test/prompt.txt" ;;
join)
  out=$1; . "$out/lean.env"
  for r in coding testing-logic; do sh "$control/.agents/tools/dispatch-policy.sh" end "$r" "$control/.claude/runtime/policy" >/dev/null 2>&1 || true; done
  cd "$project"; fail=""
  [ "$(git hash-object "$doc")" = "$docblob" ] || fail="$fail doc-changed"
  [ -f "$module" ] && [ -f "$test" ] || die "FAIL missing production or test file"
  node_modules/.bin/prettier --write "$module" "$test" >/dev/null || fail="$fail prettier"
  node_modules/.bin/eslint --fix "$module" "$test" > "$out/eslint.log" 2>&1 || fail="$fail eslint"
  printf '{"extends":"./tsconfig.json","compilerOptions":{"noEmit":true,"incremental":false,"types":["vitest/globals"]},"include":["%s","%s"],"exclude":[]}\n' "$module" "$test" > tsconfig.lean.json
  node_modules/.bin/tsc -p tsconfig.lean.json > "$out/tsc.log" 2>&1 || fail="$fail typecheck"
  rm -f tsconfig.lean.json
  node_modules/.bin/vitest run "$test" > "$out/vitest.log" 2>&1 || fail="$fail vitest"
  missing=""; for id in $(awk -F'|' '/^\| *E[0-9]+ *\|/ {gsub(/ /,"",$2); print $2}' "$doc"); do grep -Eq "['\"\`]$id([^0-9]|$)" "$test" || missing="$missing $id"; done
  [ -z "$missing" ] || fail="$fail uncovered:$missing"
  echo "tests: $(grep -E '^ +Tests ' "$out/vitest.log" | sed 's/  */ /g') | verdict: ${fail:-PASS}" ;;
*) die "unknown command $cmd" ;;
esac
