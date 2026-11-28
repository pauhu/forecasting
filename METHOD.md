# Forecasting: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for making forecasts that can be checked later. It records each forecast before the outcome is known,
compares it with a simple baseline and scores it with a rule that cannot be bent after the fact. It needs a spreadsheet
or a short script and a folder of plain files.

## The method

Work through the steps in order. A forecast that skips a step is recorded as unscored, not as a good forecast.

## 1. Write the question

Write the question as something that will be resolved by a named source on a named date. "Will weekly orders exceed 500
by 31 March, per the sales export?" is checkable. "Will sales go well?" is not.

Accept when:

- the question names the quantity, the limit or range, the resolution source and the resolution date;
- two people reading it reach the same answer about what counts.

## 2. Record the forecast before the outcome

Write each forecast into the ledger with the date it was made, the probability or the point and range, the reasons in
one or two lines, and the baseline value from step 3. Save the ledger with a hash, so a later edit to an old forecast
shows up.

Accept when:

- every forecast has a timestamp earlier than its resolution date;
- the ledger's hash is recorded on each update.

## 3. Set a naive baseline

Choose the simplest honest comparison: the last observed value, or the same period last year, or the historical rate.
Write the rule once. Use it for every question of that type. A forecast that cannot beat this baseline has not shown any
skill.

Accept when:

- the baseline rule is written in a file and applied by a script;
- the baseline value for each forecast is stored in the ledger at the time of the forecast.

## 4. Backtest by walking forward

Test the method on past dates, one date at a time. At each date, use only the data that existed on that date. Refit
the method, forecast the next period, and move on. Do not tune on the whole history and then test on a part of it.

Accept when:

- a script rejects any input whose timestamp is later than the forecast date;
- the backtest log lists each forecast date and the data cut-off used for it.

## 5. Score with a rule fixed in advance

Use a proper scoring rule. For probabilities, use the squared-error score (the squared gap between the forecast probability and the outcome, 0 or 1). For amounts, use the mean absolute error. Score every
forecast and the baseline the same way. Write the scoring rule into the ledger before the first score is computed.

Accept when:

- each resolved forecast has a score and the baseline's score beside it;
- the scoring script reproduces the same numbers from the ledger.

## 6. Group the results

Break the scores down by question type and by time horizon. An average hides cases where the method works for one kind
of question and fails for another. Show the groups with the number of forecasts in each, so a group of three is not read
as a result.

Accept when:

- the summary shows the count beside each group score;
- any group with fewer than the stated minimum count is marked as too small to judge.

## 7. Update the ledger, never the past

When an outcome arrives, add it as a new line with the resolution date and source. Never edit a past forecast. If a
forecast was wrong to record, add a correction line that says so.

Accept when:

- the ledger shows the original forecast line unchanged;
- every resolved forecast has exactly one outcome line.

## What each check proves and does not prove

- The timestamp check proves no input came from after the forecast date. It does not prove the data that existed on that
  date was complete.
- The baseline comparison proves whether the method beat a simple rule on these questions. It does not prove the method
  will beat it on future questions of a different kind.
- The proper-score check proves the scores are computed one way, the same for all forecasts. It does not prove the
  probabilities were honest.
- The group summary proves how the results split by type and horizon. Small groups prove very little, and the summary
  says so.
- The ledger hash proves the file has not changed since it was recorded. It does not prove the original entry was true
  when written.

## Done means

Done means: every forecast in the ledger was recorded before its outcome, each resolved one has a score and a baseline
score from a fixed rule, the backtest used only past data, the group summary shows its counts, and every outcome was added
as a new line. A forecast that was never scored is open, not successful.

## Files to keep in the repo

    questions.md    one entry per question, with the resolution source and date
    ledger.tsv      forecasts, baselines, outcomes and corrections, append only
    baseline.md     the naive baseline rule, written once
    scoring.md      the scoring rules, written before the first score
    backtest/       the walk-forward log, one line per forecast date and cut-off
    summary.md      scores by group, with counts and the minimum count rule

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not make a forecast correct, and it does not replace
the ledger. Where a part supports it, an answer carries a source citation, its version date, the time it was retrieved and
a receipt. Those records help you trace where the inputs came from. They do not prove a forecast right.
