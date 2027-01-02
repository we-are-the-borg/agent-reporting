#!/bin/sh
# Holds the files together: the rule is the same everywhere, and the examples are complete.
set -eu
cd "$(dirname "$0")"
failed=0
fail() { echo "$1" >&2; failed=1; }

rule() { sed -n '/^<!-- agent-reporting /,/^<!-- \/agent-reporting -->/p' "$1"; }
[ -n "$(rule rule.md)" ] || fail "rule.md: no rule between the markers"
[ "$(rule rule.md)" = "$(rule prompt.md)" ] || fail "prompt.md: the rule is not the one in rule.md"

version=$(sed -n 's/^<!-- agent-reporting \(.*\) -->$/\1/p' rule.md)
grep -q "^# The format, version $version" SPEC.md || fail "SPEC.md: the title has another version than rule.md ($version)"
grep -qxF "<!-- agent-reporting $version -->" SPEC.md || fail "SPEC.md: the marker has another version than rule.md ($version)"

for dir in examples/*/; do
  case="${dir}case.json"
  if ! jq -e '.about and .version and .texts and .expected' "$case" >/dev/null; then
    fail "$case: cannot be read, or a part is missing"
    continue
  fi
  named=$(jq -r '.texts[].file' "$case" | sort)
  there=$(cd "$dir" && ls | grep -v '^case\.json$' | sort)
  [ "$named" = "$there" ] || fail "$dir: the texts and case.json do not name the same files"
done

[ "$failed" = 0 ] && echo "All in step."
exit "$failed"
