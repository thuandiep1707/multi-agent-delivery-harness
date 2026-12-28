#!/bin/sh
# Canonical source identity for a bounded set of paths, and the diff of two identities.
# Needs only POSIX sh, awk, sort, find, tr, wc and git. No other runtime.
#
#   sh source-identity.sh snapshot <repo-root> <paths-file>   paths-file: one repo-relative path per line (file or directory)
#   sh source-identity.sh diff <identity-a> <identity-b>
#
# snapshot prints tab-separated lines:
#   vcs <git|none>
#   head <commit|->
#   file <path> <state> <hash> <x|-> <head-blob|-> <index-blob|->   sorted by path
#   outside <count> <digest>      dirty files outside the set (count and digest only)
#   digest <hash of all lines above>
#   state src:<first 16 chars of digest>
# states: clean modified staged staged+modified untracked absent symlink ignored
# Hashes are git blob ids of the raw bytes (git hash-object --no-filters), not SHA-256.
# When the directory is a git repository, paths are relative to the repository root.
# Paths containing a tab or newline are rejected. Symlinks are recorded by target text and never followed.

TAB=$(printf '\t')
die() { printf 'source-identity: %s\n' "$1" >&2; exit 3; }

snapshot() {
  repo=$1; pathsfile=$2
  [ -d "$repo" ] || die "not a directory: $repo"
  [ -r "$pathsfile" ] || die "unreadable paths file: $pathsfile"
  cd "$repo" || die "cannot enter $repo"
  vcs=none; head=-
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    vcs=git
    cd "$(git rev-parse --show-toplevel)" || die "cannot enter repository root"
    head=$(git rev-parse HEAD 2>/dev/null) || head=-
  fi
  tmp=$(mktemp -d) || die "mktemp failed"
  trap 'rm -rf "$tmp"' EXIT HUP INT TERM
  : > "$tmp/list"
  while IFS= read -r p || [ -n "$p" ]; do
    [ -n "$p" ] || continue
    p=${p%/}
    case "$p" in
      /*|..|../*|*/../*|*/..) die "path escapes the repository: $p" ;;
      *"$TAB"*) die "path contains a tab: $p" ;;
    esac
    if [ -L "$p" ]; then printf '%s\n' "$p" >> "$tmp/list"
    elif [ -d "$p" ]; then find "$p" \( -name .git -o -name node_modules \) -prune -o \( -type f -o -type l \) -print >> "$tmp/list"
    else printf '%s\n' "$p" >> "$tmp/list"
    fi
  done < "$pathsfile"
  LC_ALL=C sort -u "$tmp/list" > "$tmp/set"
  [ "$(wc -l < "$tmp/set")" -le 2000 ] || die "set exceeds 2000 files"

  : > "$tmp/status"
  if [ "$vcs" = git ]; then
    git status --porcelain=v1 -z --untracked-files=all --no-renames 2>/dev/null | tr '\0' '\n' | awk 'length($0)>3' > "$tmp/status"
  fi

  {
    printf 'vcs\t%s\n' "$vcs"
    printf 'head\t%s\n' "$head"
    while IFS= read -r p; do
      if [ -L "$p" ]; then
        printf 'file\t%s\tsymlink\t%s\t-\t-\t-\n' "$p" "$(readlink "$p")"
      elif [ ! -e "$p" ]; then
        printf 'file\t%s\tabsent\t-\t-\t-\t-\n' "$p"
      else
        h=$(git hash-object --no-filters -- "$p" 2>/dev/null) || h=unhashable
        if [ -x "$p" ]; then x=x; else x=-; fi
        state=clean; hb=-; ib=-
        if [ "$vcs" = git ]; then
          xy=$(awk -v p="$p" 'substr($0,4)==p { print substr($0,1,2); exit }' "$tmp/status")
          case "$xy" in
            '??') state=untracked ;;
            '') if git check-ignore -q -- "$p" 2>/dev/null; then state=ignored; fi ;;
            *) X=$(printf '%s' "$xy" | cut -c1); Y=$(printf '%s' "$xy" | cut -c2)
               if [ "$X" != " " ] && [ "$Y" != " " ]; then state=staged+modified
               elif [ "$X" != " " ]; then state=staged
               else state=modified; fi
               hb=$(git rev-parse "HEAD:$p" 2>/dev/null) || hb=-
               ib=$(git ls-files -s -- "$p" | awk 'NR==1{print $2}'); [ -n "$ib" ] || ib=- ;;
          esac
        fi
        printf 'file\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$state" "$h" "$x" "$hb" "$ib"
      fi
    done < "$tmp/set"
    awk 'NR==FNR { s[$0]=1; next } { if (!(substr($0,4) in s)) print }' "$tmp/set" "$tmp/status" > "$tmp/out_raw"
    : > "$tmp/out_lines"
    while IFS= read -r line; do
      p=$(printf '%s' "$line" | cut -c4-)
      if [ -L "$p" ] || [ ! -f "$p" ]; then tok=absent-or-link
      else
        sz=$(wc -c < "$p" | tr -d ' ')
        if [ "$sz" -gt 5242880 ]; then tok="size:$sz"; else tok=$(git hash-object --no-filters -- "$p" 2>/dev/null) || tok=unhashable; fi
      fi
      printf '%s\t%s\n' "$line" "$tok" >> "$tmp/out_lines"
    done < "$tmp/out_raw"
    LC_ALL=C sort "$tmp/out_lines" > "$tmp/out_sorted"
    printf 'outside\t%s\t%s\n' "$(wc -l < "$tmp/out_sorted" | tr -d ' ')" "$(git hash-object --stdin < "$tmp/out_sorted")"
  } > "$tmp/body"
  dg=$(git hash-object --stdin < "$tmp/body") || die "cannot compute digest"
  cat "$tmp/body"
  printf 'digest\t%s\n' "$dg"
  printf 'state\tsrc:%s\n' "$(printf '%s' "$dg" | cut -c1-16)"
}

diff_identities() {
  a=$1; b=$2
  [ -r "$a" ] && [ -r "$b" ] || die "unreadable identity file"
  da=$(awk -F'\t' '$1=="digest"{print $2}' "$a"); db=$(awk -F'\t' '$1=="digest"{print $2}' "$b")
  [ "$da" = "$db" ] && echo "identical${TAB}yes" || echo "identical${TAB}no"
  ha=$(awk -F'\t' '$1=="head"{print $2}' "$a"); hb=$(awk -F'\t' '$1=="head"{print $2}' "$b")
  [ "$ha" = "$hb" ] && echo "head-changed${TAB}no" || echo "head-changed${TAB}yes"
  oa=$(awk '$1=="outside"' "$a"); ob=$(awk '$1=="outside"' "$b")
  [ "$oa" = "$ob" ] && echo "outside-changed${TAB}no" || echo "outside-changed${TAB}yes"
  awk -F'\t' 'FNR==NR { if ($1=="file") A[$2]=$0; next } $1=="file" { B[$2]=$0 }
    END { for (p in A) if (A[p]!=B[p]) print p; for (p in B) if (!(p in A)) print p }' "$a" "$b" | LC_ALL=C sort -u | while IFS= read -r p; do printf 'changed\t%s\n' "$p"; done
}

case "${1:-}" in
  snapshot) [ $# -eq 3 ] || die "usage: snapshot <repo-root> <paths-file>"; snapshot "$2" "$3" ;;
  diff) [ $# -eq 3 ] || die "usage: diff <identity-a> <identity-b>"; diff_identities "$2" "$3" ;;
  *) sed -n '2,22p' "$0" | cut -c3-; exit 3 ;;
esac
