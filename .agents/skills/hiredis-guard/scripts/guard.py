"""Launch a local worker with a read-only Hiredis tree and optional single-file write."""
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parents[4]
target = root / 'source/hiredis.c'


def verify():
    for path in (root/'source', root/'referee', target):
        if path.is_symlink():
            raise SystemExit(f"Refusing symlink: {path}")
    if not target.is_file() or target.stat().st_nlink != 1:
        raise SystemExit("Expected one regular, unaliased target")
    subprocess.run(['bash', 'verify.sh'], cwd=root, check=True, stdout=sys.stderr)


def main():
    if len(sys.argv) < 3 or sys.argv[1] not in ('read', 'edit'):
        raise SystemExit('Usage: guard.py read|edit COMMAND [ARG ...]')
    verify()
    args = ['/usr/bin/bwrap', '--unshare-all', '--unshare-user', '--disable-userns',
            '--die-with-parent', '--new-session', '--cap-drop', 'ALL', '--clearenv',
            '--setenv', 'PATH', '/usr/bin:/bin', '--setenv', 'HOME', '/tmp',
            '--ro-bind', '/usr', '/usr', '--symlink', 'usr/bin', '/bin',
            '--symlink', 'usr/lib', '/lib', '--symlink', 'usr/lib64', '/lib64',
            '--proc', '/proc', '--dev', '/dev', '--tmpfs', '/tmp',
            '--ro-bind', str(root), '/work', '--ro-bind', str(root/'referee'), '/work/referee']
    if sys.argv[1] == 'edit':
        args += ['--bind', str(target), '/work/source/hiredis.c']
    args += ['--chdir', '/work', '--', *sys.argv[2:]]
    try:
        return subprocess.run(args, close_fds=True).returncode
    finally:
        verify()


if __name__ == '__main__':
    sys.exit(main())
