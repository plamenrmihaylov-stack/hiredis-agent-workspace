---
name: optimize
description: Coordinate one gated Hiredis RESP command formatting experiment with an independent population.
---
Follow AGENTS.md. Create a fresh round directory before reusing this protocol. The frozen runner writes exclusively to experiments/EXP-HC-01, so use a fresh detached checkout of the referee revision for each new round and archive its results under a new id. Use bash referee/build.sh base, python3 referee/run.py aa and python3 referee/report.py. Collect the baseline with bash sample.sh base OUT. Write the brief, three proposals and votes. Save the winning source diff. Run bash referee/build.sh candidate before python3 referee/run.py pairs. Preserve all runs and report all rows. Repeat profiling on the candidate and follow the PMU instructions in README.md. Never replace the original raw evidence.

Launch workers through [hiredis-guard](../hiredis-guard/SKILL.md). Use read mode for proposals and edit mode for the selected in-place change. Never give workers direct host editing tools.
