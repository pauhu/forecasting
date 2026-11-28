#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a ledger row with a repeated id, a forecast with no baseline, or an outcome dated before its forecast.
f=ledger.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
function v(n) { return $(c[n]) }
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1
  for (i = 1; i <= NF; i++) c[$i] = i
  n = split("line_id kind ref made_at question_id probability baseline outcome source date note", req, " ")
  for (k = 1; k <= n; k++) if (!(req[k] in c)) { print "FAIL: " FILENAME " has no " req[k] " column"; exit 1 }
  next
}
{
  id = v("line_id"); kd = v("kind"); rf = v("ref")
  if (id == "" || (id in seen)) { printf "FAIL: line %d has a blank or repeated line_id\n", NR; exit 1 }
  seen[id] = 1
  if (kd == "forecast") {
    if (v("made_at") == "" || v("question_id") == "" || v("probability") == "" || v("baseline") == "") { printf "FAIL: forecast line %d lacks made_at, question, probability or baseline\n", NR; exit 1 }
    made[id] = v("made_at")
  } else if (kd == "outcome") {
    if (!(rf in made)) { printf "FAIL: outcome line %d refers to no earlier forecast\n", NR; exit 1 }
    if (v("outcome") != "0" && v("outcome") != "1") { printf "FAIL: outcome line %d needs outcome 0 or 1\n", NR; exit 1 }
    if (v("source") == "" || v("date") == "") { printf "FAIL: outcome line %d lacks source or date\n", NR; exit 1 }
    if (v("date") < made[rf]) { printf "FAIL: outcome line %d is dated before its forecast\n", NR; exit 1 }
    if (rf in nout) { printf "FAIL: forecast %s has more than one outcome line\n", rf; exit 1 }
    nout[rf] = 1
  } else if (kd == "correction") {
    if (!(rf in made) || v("note") == "") { printf "FAIL: correction line %d needs an earlier forecast ref and a note\n", NR; exit 1 }
  } else { printf "FAIL: line %d has an unknown kind\n", NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
