---
name: hiredis-guard
description: Run Hiredis optimization workers with read-only referee mounts and a single writable source file for the selected edit. Use for proposals, applying the winning patch, or checking isolation.
---

From the Hiredis repository root, follow AGENTS.md and use the launcher for every worker command. Require Linux Bubblewrap with user namespaces. Stop on launch or verification failure. Never fall back to unrestricted editing.

- Inspect with `python3 .agents/skills/hiredis-guard/scripts/guard.py read cat source/hiredis.c`.
- After selection, pass a reviewed in-place script through stdin with `python3 .agents/skills/hiredis-guard/scripts/guard.py edit python3 - < /path/to/edit.py`. Use direct writes to source/hiredis.c. Rename-based editors cannot replace the mount.
- Test isolation with `bash .agents/skills/hiredis-guard/scripts/test.sh`. The test uses a disposable clone.
- Review the diff after every edit, including failed commands. The trusted coordinator runs correctness, builds, measurements and logging outside the worker. Never give workers an unrestricted shell or host file tools.

Only launched processes and their descendants are confined. The repository is readable, including Git metadata. Keep secrets outside it. Workers have private temporary space, no host network and no inherited environment. Use stdin and stdout for worker communication.
