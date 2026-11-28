#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a summary group with no count, a count below the minimum not marked too small to judge, or a bad minimum.
f=summary.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
min=$(sed -n 's/^Minimum count (whole number):[[:space:]]*//p' "$f" | sed -n 1p)
case "$min" in ''|*[!0-9]*) [ -z "$min" ] || { echo "FAIL: minimum count is not a whole number"; exit 1; } ;; esac
awk -v min="$min" '
/^- / && !/</ {
  if (match($0, /\(n=[0-9]+\)/) == 0) { print "FAIL: a group line has no count (n=...)"; exit 1 }
  if (min == "") { print "FAIL: groups listed but no minimum count"; exit 1 }
  n = substr($0, RSTART + 3, RLENGTH - 4)
  if (n + 0 < min + 0 && $0 !~ /too small to judge/) { print "FAIL: group with n=" n " is below the minimum and not marked too small to judge"; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
