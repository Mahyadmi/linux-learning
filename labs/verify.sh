#!/usr/bin/env bash
# Smoke test the supplied fixtures and recovery exercise.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
output=$(bash "$here/setup.sh")
root=${output#Practice root: }
cd "$root"
[[ $(cat week01/current/report) == old ]]
[[ $(awk '$1=="api.v1" && $2>=500 {s+=$3;n++} END {print s/n}' week02/access) == 100 ]]
[[ $(awk '$3=="Z" {n++} END {print n}' week04/processes) == 2 ]]
[[ $(grep -c '^Inst ' week05/plan) == 2 ]]
[[ $(awk '$3==0 {print $4}' week07/storage) == /srv/reports ]]
cd week11
tar -czf snapshot.tar.gz -C source .
tar -xzf snapshot.tar.gz -C restore
diff -ru source restore
cd ../week12
cp expected/daily.csv baseline
for f in missing empty malformed stale; do
  case "$f" in
    empty) : >empty ;;
    malformed) printf '2026-12-01,bad\n2026-12-02,3\n' >malformed ;;
    stale) printf '2026-11-30,9\n2026-12-01,8\n' >stale ;;
  esac
  if bash "$here/publish.sh" "$f" expected 2>/dev/null; then exit 1; fi
  cmp baseline expected/daily.csv
done
if bash "$here/publish.sh" incoming.csv fallback 2>/dev/null; then exit 1; fi
cmp baseline expected/daily.csv
bash "$here/publish.sh" incoming.csv expected
cmp incoming.csv expected/daily.csv
echo "Practice checks passed in $root"

if [[ $(uname -s) == Linux ]]; then
  cd "$root"
  ln -sfn releases/v2 week01/current
  [[ $(cat week01/current/report) == new && $(cat week01/pinned) == old ]]
  chmod g+x week03/team
  [[ $(stat -c %a week03/team) == 750 ]]
  [[ $(stat -c %a week03/team/report) == 640 ]]
  (umask 027; touch note; mkdir notes)
  [[ $(stat -c %a note notes) == $'640\n750' ]]
  (cd week11/source && sha256sum report settings) > manifest
  (cd week11/restore && sha256sum -c ../../manifest)
  echo "Linux link, permission and integrity checks passed"
fi
