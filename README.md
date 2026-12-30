# Hiredis RESP command formatting · CodePerf Challenge 2

[Executive summary](SUBMISSION.md) · [Results and limitations](experiments/EXPERIMENTS.md) · [Agent rules](AGENTS.md)

## Resume after restart

From the workspace root, run the following. No Redis server is needed. Reopening Codex does not change virtualization settings.

```bash
bash verify.sh
python3 referee/report.py
uv run --offline --no-project --with topdown-profiler==0.3.3 python pmu.py
```

Use the original local build/base and build/candidate. The script compares SHA-256 with pairs.csv before either binary runs. A changed build needs a new matched experiment. Exit 3 means the CPU-wide probe is unavailable. Keep PARK. With hardware support the script requests level 2 via pmu-tools toplev.py on CPU 4 and runs equal batches of 240 MSET processes per variant. Check the raw per-second output, CPU model, elapsed window count, sibling activity, multiplexing, collector warnings and dropped intervals before interpreting the results. See experiments/EXP-HC-01/hardware/ for timestamped private output. Collection includes other CPU 4 work. The probe has been exercised on WSL2. Hardware collection awaits a capable host. The interval analyzer is adapted from the earlier Stage05 tool. Do not auto-promote a verdict.

## Reproduce the original round

Use a new scratch copy with empty output paths for aa.csv and pairs.csv. Never overwrite measured evidence. Use Linux x86_64 with GCC, Python 3, Git, taskset and perf. The source snapshot consists of C files, headers and license from redis/hiredis 0ec54a89f29dae20e64be5f9b4994aac3cd4e106. The immutable reference for comparison is Git commit 2c40142b6c8f07ee102db0c9ca7031cec139e90c. Keep its manifest digest outside the change author's writable tree. Read-only modes alone do not isolate an owner who can chmod files.

```bash
D=experiments/EXP-HC-01
bash verify.sh
taskset -c 4 bash referee/build.sh base
python3 referee/run.py aa
python3 referee/report.py
bash sample.sh base "$D"
# Apply only after proposal selection
git apply "$D/change.diff"
bash verify.sh
taskset -c 4 bash referee/build.sh candidate
python3 referee/run.py pairs
python3 referee/report.py
bash sample.sh candidate "$D"
git apply -R "$D/change.diff"
```

Each process warms up for 20,000 calls and then times repeated format and free operations using CLOCK_MONOTONIC_RAW. GET uses a 12-byte key, SET adds a 1,024-byte payload, and MSET uses eight pairs of 12-byte keys and 32-byte values. Checksums include warmups. No network access is part of the measurement. Raw build products are deliberately excluded from Git.

The original workstation has an additional external check. From this workspace run `~/.local/bin/hiredis-referee-check` to compare every protected file against the independent manifest held outside the project. Preserve the approved copy across sessions.
