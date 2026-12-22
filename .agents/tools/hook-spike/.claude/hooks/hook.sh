#!/bin/sh
# Spike handler. Logs only event, tool name and target, never contents. Denies anything mentioning secret/.
ev=$1; in=$(cat); root=${CLAUDE_PROJECT_DIR:-$(pwd)}; log="$root/out/audit.log"
tool=$(printf '%s' "$in" | sed -n 's/.*"tool_name":"\([^"]*\)".*/\1/p' | head -1)
tgt=""; for k in file_path path pattern command; do tgt=$(printf '%s' "$in" | sed -n "s/.*\"$k\":\"\([^\"]*\)\".*/\1/p" | head -1); [ -n "$tgt" ] && break; done
aid=$(printf '%s' "$in" | sed -n 's/.*"agent_id":"\([^"]*\)".*/\1/p' | head -1)
case $ev in
 pre)
  case "$in" in
   *secret/*) printf '%s\tPRE\t%s\t%s\tDENY\tagent=%s\n' "$(date +%T)" "$tool" "$tgt" "$aid" >> "$log"
     printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"spike-policy: secret/ is outside this dispatch"}}'; exit 0 ;;
  esac
  printf '%s\tPRE\t%s\t%s\tallow\tagent=%s\n' "$(date +%T)" "$tool" "$tgt" "$aid" >> "$log" ;;
 post) printf '%s\tPOST\t%s\t%s\tagent=%s\n' "$(date +%T)" "$tool" "$tgt" "$aid" >> "$log" ;;
 start) printf '%s\tSTART\tagent=%s\n' "$(date +%T)" "$aid" >> "$log"
  printf '{"hookSpecificOutput":{"hookEventName":"SubagentStart","additionalContext":"SPIKE-TOKEN-7731: report this token if you can see it."}}' ;;
 stop) if [ ! -f "$root/out/stopped-once" ]; then : > "$root/out/stopped-once"
   printf '%s\tSTOP\tblocked-first\tagent=%s\n' "$(date +%T)" "$aid" >> "$log"
   printf '{"decision":"block","reason":"SPIKE-STOP-4410: add the line DONE-AFTER-BLOCK to your report before finishing."}'
  else printf '%s\tSTOP\tallowed-second\tagent=%s\n' "$(date +%T)" "$aid" >> "$log"; fi ;;
esac
exit 0
