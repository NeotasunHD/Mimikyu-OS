#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
run() { bash scripts/review.sh "$@"; }
run 0630 examples/events.tsv > "$tmp/out"
diff -u examples/expected.tsv "$tmp/out"
run 2100 examples/events.tsv | diff -u examples/expected.tsv -
for time in 0600 2130 2330; do
  test "$(run "$time" examples/events.tsv)" = DEFER
done
for time in 2400 1060 9 0815; do
  if run "$time" examples/events.tsv; then exit 1; fi
done
printf 'a\tnew\na\tanswered\n' > "$tmp/d"
test "$(run 0800 "$tmp/d")" = ""
printf 'a\tnew\nb\tinvalid\n' > "$tmp/d"
if run 0800 "$tmp/d" > "$tmp/out"; then exit 1; fi
test ! -s "$tmp/out"
if run 0800 "$tmp/missing"; then exit 1; fi
echo PASS
