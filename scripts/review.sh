#!/usr/bin/env bash
# Offline replay. Emits review candidates only. Never sends a message.
set -eu
export LC_ALL=C
if [[ $# != 2 || ! $1 =~ ^([01][0-9]|2[0-3])(00|30)$ || ! -f $2 || ! -r $2 ]]; then
  echo 'Usage: bash scripts/review.sh HHMM FILE.tsv (00 or 30 minutes)' >&2
  exit 2
fi
if [[ $1 < 0630 || $1 > 2100 ]]; then
  echo DEFER
  exit 0
fi
awk -F '\t' '
  NF != 2 || $1 !~ /^[A-Za-z0-9_-]+$/ || $2 !~ /^(new|answered|seen)$/ {
    bad=1; exit 2
  }
  !($1 in known) { known[$1]=1; ids[++n]=$1 }
  $2 != "new" { skip[$1]=1 }
  END {
    if (bad) exit 2
    for (i=1; i<=n; i++)
      if (!(ids[i] in skip)) print ids[i] "\tREVIEW"
  }
' < "$2"
