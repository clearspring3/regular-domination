#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp extremal.py alternate.py "$work/"
g++ -std=c++20 -O2 replay.cpp -o "$work/replay"
for pair in '12 6' '14 7' '15 8'; do
    set -- $pair
    stem=test${1}_$2
    (cd "$work" && python3 extremal.py "$1" "$2")
    cmp "$stem.cnf" "$work/$stem.cnf"
    "$work/replay" "$stem"
    (cd "$work" && python3 alternate.py "$1" "$2")
    code=0
    kissat "$work/alt$1.cnf" >"$work/solver.log" || code=$?
    test "$code" -eq 20
    grep '^s UNSATISFIABLE' "$work/solver.log"
done
python3 -c 'assert __debug__'
test -z "${PYTHONOPTIMIZE:-}"
python3 audit.py
for f in Small Witness Reduction; do
    lean +v4.35.0 -j2 "$f.lean"
done
