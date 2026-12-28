#!/bin/sh
# Per-dispatch policy for guard.sh. POSIX sh + awk only.
#   dispatch-policy.sh begin <control-root> <role> <phase> <dispatch-id> <spec-file> [policy-dir]
#   dispatch-policy.sh end   <role> [policy-dir]       archive the audit log, remove the policy
#   dispatch-policy.sh check <role> [policy-dir]       summarize the audit log of the last dispatch, derive the level
# Spec file (written by Main from the handoff), one per line, absolute paths:
#   read=<file or dir>   write=<file or dir>   command=<exact command>   forbid=<path that no read/write may touch>
# begin adds the role module, the phase templates and rules from dispatch-roles.yaml (read only), and refuses:
#   a relative path or one with .. ; a command when the role/phase has shell: none; a read or write that equals,
#   contains or sits inside a forbid path; a policy already active for the role (end it first: no sharing).
# Policy dir default: <control-root>/.claude/runtime/policy (must match guard.sh).
die() { echo "dispatch-policy: $*" >&2; exit 2; }
cmd=$1; shift
here=$(cd "$(dirname "$0")" && pwd)
case $cmd in
begin)
  cr=$1; role=$2; phase=$3; did=$4; spec=$5; pd=${6:-$cr/.claude/runtime/policy}
  [ -n "$did" ] && [ -f "$spec" ] || die "usage: begin <control-root> <role> <phase> <dispatch-id> <spec-file> [policy-dir]"
  [ -f "$here/dispatch-roles.yaml" ] || die "dispatch-roles.yaml missing"
  mkdir -p "$pd" || die "cannot create $pd"
  [ ! -f "$pd/$role.policy" ] || die "a policy is already active for $role: $(sed -n 's/^dispatch-id=//p' "$pd/$role.policy"); run end first"
  rm -f "$pd/$role.audit.log"
  tbl=$(awk -v role="$role" -v phase="$phase" '
    /^common-templates:/ { s=$0; sub(/^[^\[]*\[/,"",s); sub(/\].*/,"",s); n=split(s,a,/, */); for(i=1;i<=n;i++) print "file\t" a[i]; next }
    /^  [a-z-]+:[ ]*$/ { inrole = ($1 == role ":"); inphase=0; next }
    inrole && /^    module:/ { print "file\t" $2 "/AGENT.md"; print "file\t" $2 "/manifest.yaml"; next }
    inrole && /^    shell:/ { rs=$2; next }
    inrole && /^      [a-z-]+:[ ]*$/ { inphase = ($1 == phase ":"); if (inphase) { found=1; ps=rs }; next }
    inrole && inphase && /^        shell:/ { ps=$2; next }
    inrole && inphase && /^        (templates|rules):/ { s=$0; sub(/^[^\[]*\[/,"",s); sub(/\].*/,"",s); n=split(s,a,/, */); for(i=1;i<=n;i++) print "file\t" a[i]; next }
    END { print "shell\t" ps; print "found\t" (found ? 1 : 0) }' "$here/dispatch-roles.yaml")
  [ "$(echo "$tbl" | awk -F'\t' '$1=="found"{print $2}')" = 1 ] || die "unknown role/phase: $role $phase"
  shellmode=$(echo "$tbl" | awk -F'\t' '$1=="shell"{print $2}')
  {
    echo "dispatch-id=$did"
    echo "$tbl" | awk -F'\t' -v cr="$cr" '$1=="file"{print "read-allow=" cr "/" $2}'
    awk -F= '$1=="read"||$1=="write"||$1=="command"{ k=$1; sub(/^[^=]*=/,""); print (k=="read"?"read-allow=":k=="write"?"write-allow=":"command=") $0 }' "$spec"
  } > "$pd/$role.policy.tmp"
  bad=$(awk -F= '
    /^(read|write)-allow=/ { v=$0; sub(/^[^=]*=/,"",v); if (substr(v,1,1)!="/" || index(v,"/../")>0 || v ~ /\/\.\.$/) print "path not absolute or has ..: " v }
    /^command=/ { if (mode=="none") print "command given but shell is none for this phase: " $0 }' mode="$shellmode" "$pd/$role.policy.tmp")
  forb=$(awk -F= '$1=="forbid"{v=$0; sub(/^[^=]*=/,"",v); print v}' "$spec")
  for f in $forb; do
    hit=$(awk -v f="$f" '/^(read|write)-allow=/ { v=$0; sub(/^[^=]*=/,"",v); sub(/\/+$/,"",v); g=f; sub(/\/+$/,"",g)
      if (v==g || index(v,g "/")==1 || index(g,v "/")==1) print "overlaps forbidden " f ": " v }' "$pd/$role.policy.tmp")
    [ -z "$hit" ] || bad="$bad
$hit"
  done
  if [ -n "$bad" ]; then rm -f "$pd/$role.policy.tmp"; echo "$bad" | sed '/^$/d' >&2; die "refused, no policy written"; fi
  mv "$pd/$role.policy.tmp" "$pd/$role.policy"
  echo "policy $role/$phase dispatch=$did reads=$(grep -c '^read-allow=' "$pd/$role.policy") writes=$(grep -c '^write-allow=' "$pd/$role.policy") commands=$(grep -c '^command=' "$pd/$role.policy") shell=$shellmode"
  ;;
end)
  role=$1; pd=${2:-.claude/runtime/policy}
  [ -f "$pd/$role.policy" ] || die "no active policy for $role"
  did=$(sed -n 's/^dispatch-id=//p' "$pd/$role.policy")
  rm -f "$pd/$role.policy"
  if [ -f "$pd/$role.audit.log" ]; then mv "$pd/$role.audit.log" "$pd/$role.$did.audit.log"; echo "ended $role dispatch=$did archived=$pd/$role.$did.audit.log"
  else echo "ended $role dispatch=$did NO audit log was written (the guard did not run for this dispatch)"; fi
  ;;
check)
  role=$1; pd=${2:-.claude/runtime/policy}; want=$3
  # only the log of the named dispatch, or of the active one; never "the latest" of the role
  [ -n "$want" ] || want=$(sed -n 's/^dispatch-id=//p' "$pd/$role.policy" 2>/dev/null)
  [ -n "$want" ] || die "no active policy for $role and no dispatch id given: check <role> <dir> <dispatch-id>"
  log=$pd/$role.audit.log; [ -f "$pd/$role.policy" ] || log=$pd/$role.$want.audit.log
  [ -f "$log" ] || die "dispatch $want of $role has no audit log: the guard did not run, this is not L1"
  awk -F'\t' -v lf="$log" '
    $2=="PRE" { pre++; if ($5=="DENY") { deny++; d[$3 ": " $4 " (" $6 ")"]=1 } if ($6=="NO-POLICY") nop++; if ($7!="") ids[$7]=1 }
    $2=="POST" { post++ }
    END { n=0; for (i in ids) n++
      printf "log=%s\ncalls=%d completed=%d denied=%d no-policy=%d dispatch-ids=%d\n", lf, pre, post, deny, nop, n
      for (k in d) print "  denied: " k
      if (nop>0) print "level: not L1 (calls ran without an active policy)"
      else if (pre==0) print "level: undetermined (no calls logged)"
      else if (n!=1) print "level: not L1 (log mixes dispatches or has none)"
      else print "level: L1 evidence present (every call logged under one dispatch id; hook is a detective proof, confirm the role could not bypass it)" }' "$log"
  ;;
*) die "usage: begin|end|check" ;;
esac
