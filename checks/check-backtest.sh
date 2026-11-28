#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a backtest row with a data cut-off later than its forecast date, or a blank date.
f=backtest/log.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h { h = 1; next }
{
  if ($1 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/ || $2 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { printf "FAIL: %s line %d has no ISO forecast date or cut-off\n", FILENAME, NR; exit 1 }
  if ($2 > $1) { printf "FAIL: %s line %d uses data later than its forecast date\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
