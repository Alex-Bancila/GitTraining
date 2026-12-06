#!/usr/bin/env bash
# The one CI check of this repository. Exercise 5 breaks it on purpose.
set -u
fail=0
err() { echo "::error file=$1::$2"; fail=1; }

for f in team/*.md; do
  [ -e "$f" ] || continue
  [ "$f" = "team/README.md" ] && continue
  name=$(basename "$f" .md)
  text=$(tr -d '\r' < "$f")   # a file saved with Windows line endings still passes
  [[ "$name" =~ ^[a-z0-9-]+$ ]] || err "$f" "the file name must be your GitHub username in lower case"
  grep -qE '^Name: .+' <<< "$text" || err "$f" "missing the line 'Name: <your name>'"
  grep -qiE "^GitHub: @${name}\$" <<< "$text" || err "$f" "the line 'GitHub: @${name}' must match the file name"
  grep -qE '^Role: .+' <<< "$text" || err "$f" "missing the line 'Role: <what you do in OSUBB>'"
done

if grep -rnE '^(<<<<<<<|=======|>>>>>>>)( |$)' --include='*.md' . ; then
  echo "::error::conflict markers are still in a file"
  fail=1
fi

[ "$fail" -eq 0 ] && echo "All checks passed."
exit "$fail"
