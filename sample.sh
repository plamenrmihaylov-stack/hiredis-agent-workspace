#!/bin/bash
set -euo pipefail
v=$1
out=$2
[[ $v == base || $v == candidate ]]
sha256sum -c build/$v.passed
mkdir -p "$out"
tmp=$(mktemp -d)
trap 'rm -f "$tmp/perf.data"; rmdir "$tmp"' EXIT
taskset -c 4 perf record -q -o "$tmp/perf.data" -e cpu-clock:u -F 499 --user-callchains -g -- bash -c 'for i in {1..7}; do "$1" 17 || exit; done' _ "$PWD/build/$v" >"$out/$v-work.txt"
perf script -i "$tmp/perf.data" -F comm,ip,sym,dso | awk -v v="$v" 'NF==1{on=($1==v);next} on&&NF>=3{print $2;on=0}' |sed -E 's/\+0x[0-9a-f]+$//' |sort|uniq -c|sort -rn > "$out/$v-self.txt"
test -s "$out/$v-self.txt"
head "$out/$v-self.txt"
