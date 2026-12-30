# The project I chose, and why

Hiredis builds Redis protocol messages for clients. Measuring binary command formatting directly isolates CPU costs from network latency.

# The workspace I built

Harness: a standalone GET, SET and eight-pair MSET driver. Correctness gate: 25 upstream formatting checks and an independent Python byte oracle over 4,052 cases plus NULL target handling. The harness and gate were frozen in Git before the round. Local read-only modes, a pinned manifest, binary hashes and a source diff constrain changes. They do not guarantee isolation from an account that can rewrite its own files.

# What I did

EXP-HC-01 — PARK. Three independent proposers chose short decimal bulk lengths. The winning patch writes lengths below 100 directly and preserves the general formatter for longer values.

# What I found

MSET throughput rose from 1.843 to 12.274 million formatted commands/s. GET and SET also improved. Keep the original library pending independent verification. These are local CPU measurements, with no Redis server or transport in the measured loop.

# How confident I am

Noise floor: 2.20% on MSET, 3.14% on GET and 5.83% on SET. Seven interleaved pairs passed the timing gate. Candidate GET spread reached 33.40%. Software samples suggest fewer formatting costs, but most baseline leaves lacked symbols and hardware cycles were unavailable.

# What the agent got wrong, and how I caught it

The initial software profiling approach left 593 of 700 baseline leaves unresolved. Checking the unknown count exposed the attribution gap. I retained the timing result, withheld acceptance and added a separate hardware probe for follow-up.

# My setup

Intel Core 3 100U, logical CPU 4, Ubuntu 26.04.1 on WSL2, GCC 15.2, native optimized C build. No PMU access or elevated kernel permissions.
