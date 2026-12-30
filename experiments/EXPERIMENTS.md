# Hiredis experiments

## EXP-HC-01 · 30 December 2026 · PARK

Target redisFormatCommandArgv in source/hiredis.c. Hypothesis: direct decimal stores for lengths below 100 eliminate 17 bulk sprintf calls on the 8-pair MSET row and raise median throughput by more than the measured floor. Keep the argument count formatter and the fallback for lengths of 100 and above. [Proposals and vote](EXP-HC-01/population/votes.md) selected proposal 2. Proposals 1 and 3 retained size_t arithmetic. Their code was identical. [Patch](EXP-HC-01/change.diff) retained, baseline source restored.

Ubuntu 26.04.1 WSL2, Intel Core 3 100U on logical CPU 4, GCC 15.2 -O3 -march=native -fno-omit-frame-pointer. Initial load 0.20, 0.44, 0.50. Other workstation activity was uncontrolled. Upstream hiredis.c history checked to 1d18adbf41, matching the source in 0ec54a8. cpu-perf library_status d347f68e430b, 248/291 indexed. ask on those flags and MSET profiling returned GCC x86 Options with no direct speed evidence. See proposals for individual consultations.

Both [baseline](EXP-HC-01/base.log) and [candidate](EXP-HC-01/candidate.log) passed 25 upstream tests, 4,052 independent comparisons and the null-target check. [Commands](../README.md) and raw [A/A](EXP-HC-01/aa.csv) and [alternating runs](EXP-HC-01/pairs.csv) are retained. Seven repetitions each. Medians in million formatted commands per second. Spread is range divided by median.

| Workload | A/A | Floor | Base | Candidate | Change | Base spread | Candidate spread |
|---|---:|---:|---:|---:|---:|---:|---:|
| GET |10.570|3.14%|10.514|22.324|+112.33%|4.04%|33.40%|
| SET |6.907|5.83%|6.887|10.503|+52.51%|3.37%|3.63%|
| MSET |1.837|2.20%|1.843|12.274|+566.11%|5.06%|10.73%|

All checksums agreed. Timing passed. Large GET candidate spread and fixed baseline-first ordering limit precision. Payload bytes include embedded NULs. This is a formatting microbenchmark without a server, network or command execution. Do not extrapolate to Redis request latency.

Each software profile covered 7 processes × 370,000 MSET calls including warmup, at a target 499 Hz cpu-clock:u. The sprintf family accounted for 36/700 baseline leaves versus 4/104 candidate leaves. Counts per unit work fell, but the unresolved counts of 593 and 38 make attribution uncertain. The population reviewed this once. The evidence does not justify accepting the change.

| TMA slots | Baseline | Candidate |
|---|---|---|
| Frontend_Bound | unavailable | unavailable |
| Bad_Speculation | unavailable | unavailable |
| Backend_Bound | unavailable | unavailable |
| Retiring | unavailable | unavailable |

Both taskset -c 4 perf stat -e cycles:u,instructions:u -- true and the CPU-wide check reported unsupported cycles. perf_event_paranoid was 2. No PMU, no TMA samples, children, quality estimates or run IDs. Not pushed. See [probe](EXP-HC-01/pmu.txt). Retry with the saved hashes after checking WSL exposure. No claim of hardware confirmation.
