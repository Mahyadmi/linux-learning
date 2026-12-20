#!/usr/bin/env bash
# Run from a fresh week12 practice directory. Models mount validation with a path.
set -eu
[[ $# == 2 ]] || { echo "usage: bash publish.sh input.csv expected" >&2; exit 2; }
input=$1
dest=$2
[[ $dest == expected && -d expected && ! -L expected ]] || {
  echo "unapproved practice destination" >&2; exit 3;
}
[[ -f $input && -r $input ]] || { echo "input unavailable" >&2; exit 4; }
umask 077
tmp=$(mktemp "$dest/.candidate.XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
awk -F, '
  NF != 2 || $2 !~ /^[0-9]+$/ {bad=1}
  NR==1 && $1!="2026-12-01" {bad=1}
  NR==2 && $1!="2026-12-02" {bad=1}
  {print}
  END {if (bad || NR!=2) exit 1}
' "$input" >"$tmp" || { echo "invalid practice data" >&2; exit 5; }
mv -f -- "$tmp" "$dest/daily.csv"
echo "Published two validated rows"
