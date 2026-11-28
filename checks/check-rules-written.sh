#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a baseline or scoring rule that has rule text without a written date, or a date without rule text.
for f in baseline.md scoring.md; do
  [ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
  r=$(sed -n 's/^Rule[^:]*:[[:space:]]*//p' "$f" | sed -n 1p)
  d=$(sed -n 's/^Written[^:]*:[[:space:]]*//p' "$f" | sed -n 1p)
  [ -z "$r" ] && [ -z "$d" ] && continue
  [ -n "$r" ] || { echo "FAIL: $f has a written date but no rule text"; exit 1; }
  case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) echo "FAIL: $f has no written date as YYYY-MM-DD"; exit 1 ;; esac
done
echo "PASS: baseline.md and scoring.md"
