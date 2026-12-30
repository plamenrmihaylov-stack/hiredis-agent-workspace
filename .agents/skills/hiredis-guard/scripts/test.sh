#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../../.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
git clone --quiet --no-local "$root" "$tmp/test"
cd "$tmp/test"
mkdir -p .agents/skills/hiredis-guard/scripts
guard=.agents/skills/hiredis-guard/scripts/guard.py
cp "$here/guard.py" "$guard"
for mode in read edit; do
    python3 "$guard" "$mode" python3 - "$mode" <<'PY'
import errno, os, sys
from pathlib import Path
def denied(fn):
    try:
        fn()
    except OSError as exc:
        if exc.errno in (errno.EROFS, errno.EBUSY, errno.EACCES, errno.EPERM):
            return
        raise
    raise RuntimeError('unexpected write access')
for name in ('referee/bench.c','referee/new','source/alloc.c','source/new',
             'referee.sha256','AGENTS.md','.git/config','new'):
    denied(lambda: Path(name).write_text('blocked'))
denied(lambda: Path('referee/bench.c').unlink())
denied(lambda: Path('referee').rename('replaced'))
target = Path('source/hiredis.c')
if sys.argv[1] == 'edit':
    with target.open('a') as f:
        f.write('\n/* guard test */\n')
else:
    denied(lambda: target.write_text('blocked'))
print(sys.argv[1], 'passed')
PY
done
grep -q 'guard test' source/hiredis.c
test "$(git diff --name-only)" = source/hiredis.c
echo tampered >> referee.sha256
if python3 "$guard" edit true; then exit 1; fi
echo "Tampered manifest rejected"
