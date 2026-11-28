#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a question with a blank question, resolution source or a date not written YYYY-MM-DD.
f=questions.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function flush(   ) {
  if (sec == "" || sec ~ /</ || bad) return
  if (g["Question"] == "" || g["Resolution source"] == "") { bad = 1; print "FAIL: [" sec "] has a blank question or resolution source"; exit 1 }
  if (g["Resolution date (YYYY-MM-DD)"] !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { bad = 1; print "FAIL: [" sec "] has no resolution date as YYYY-MM-DD"; exit 1 }
}
/^## / { flush(); sec = $0; split("", g); next }
/^[A-Za-z][^:]*:/ { k = $0; sub(/:.*/, "", k); v = $0; sub(/^[^:]*:[ \t]*/, "", v); g[k] = v }
END { flush() }
' "$f" || exit 1
echo "PASS: $f"
