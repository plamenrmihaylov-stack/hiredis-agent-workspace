#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
sha256sum --quiet -c referee.sha256
[[ $1 == base || $1 == candidate ]] || exit 2
rm -f "build/$1.passed"
mkdir -p build
flags=(-std=gnu11 -O3 -g -fno-omit-frame-pointer -march=native -Isource)
src=(source/{alloc,async,hiredis,net,read,sds,sockcompat}.c)
gcc "${flags[@]}" -fPIC -shared "${src[@]}" -o build/"$1".so
gcc "${flags[@]}" referee/upstream.c "${src[@]}" -o build/upstream-test
build/upstream-test
python3 referee/gate.py "$PWD/build/$1.so"
gcc "${flags[@]}" referee/bench.c "${src[@]}" -o build/"$1"
sha256sum build/"$1" >build/"$1".passed
cat build/"$1".passed
