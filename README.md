# Pauhu Forecasting

Forecasting method: write checkable forecasts, score them against outcomes and baselines. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy.

- `questions.md`: one entry per question, with its resolution source and date (YYYY-MM-DD).
- `ledger.tsv`: forecasts, baselines, outcomes and corrections, append only (header only).
- `baseline.md`: the naive baseline rule, written once.
- `scoring.md`: the scoring rules, written before the first score.
- `backtest/log.tsv`: one line per forecast date with the data cut-off used.
- `summary.md`: scores by group with counts and the minimum count.
- `checks/check-questions.sh`: fails a question with a blank field or a bad date.
- `checks/check-ledger.sh`: fails a repeated id, a forecast with no baseline, or an outcome dated before its forecast.
- `checks/check-backtest.sh`: fails a row whose data cut-off is later than its forecast date.
- `checks/check-rules-written.sh`: fails a baseline or scoring rule with no rule text or written date.
- `checks/check-summary.sh`: fails a group with no count, or a small group not marked as too small to judge.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
