#!/usr/bin/env bash
# Creates private sample data only. No system configuration changes.
set -eu
umask 077
base=$(mktemp -d "${TMPDIR:-/tmp}/linux-course.XXXXXXXX")
cd "$base"
mkdir week0{1..9} week10 week11 week12
mkdir -p week01/releases/{v1,v2}
echo old >week01/releases/v1/report
echo new >week01/releases/v2/report
ln -s releases/v1 week01/current
ln week01/current/report week01/pinned
printf 'api.v1 200 10\napiXv1 503 20\napi.v1 503 80\napi.v1 500 120\n' >week02/access
mkdir week03/team
printf 'draft\n' >week03/team/report
chmod 740 week03/team
chmod 640 week03/team/report
printf 'pid ppid state\n41 1 S\n50 41 Z\n51 41 Z\n52 41 S\n' >week04/processes
printf 'Inst client [1] (2)\nRemv dashboard [1]\nInst library [1] (2)\nConf client (2)\n' >week05/plan
printf '[Unit]\nDescription=Practice report\n[Service]\nType=oneshot\nExecStart=/usr/bin/printf ready\n' >week06/report.service
printf '09:00 report started\n09:01 missing input\n09:01 exit=2\n09:03 start limit reached\n' >week06/journal
printf 'device blocks_free inodes_free mount\nvda2 900000 40000 /\nvdb1 320000 0 /srv/reports\n' >week07/storage
printf 'ok\n' >week08/ready
printf '192.0.2.70/26\n198.51.100.0/24 via 192.0.2.2\ndefault via 192.0.2.1\n' >week08/routes
printf 'api 200\napi 503\n' >week09/events
printf 'old report\n' >week09/report
printf 'time reads sectors ms stall_us\n0 1000 8000 2000 12000000\n10 1200 11200 3000 14500000\n' >week10/sample
mkdir week11/{source,restore}
printf 'approved\n' >week11/source/report
printf 'port=8000\n' >week11/source/settings
cd week12
mkdir expected fallback
printf '2026-12-01,12\n2026-12-02,15\n' >incoming.csv
printf '2026-11-30,9\n' >expected/daily.csv
: >fallback/daily.csv
printf '09:00 expected volume unavailable\n09:04 input missing\n09:05 formatter exit=0\n09:05 published fallback/daily.csv\n' >events
printf 'Practice root: %s\n' "$base"
