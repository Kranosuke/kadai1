#!/bin/bash
# SPDX-FileCopyrightText: 2026 YOUR_NAME
# SPDX-License-Identifier: BSD-3-Clause

cd "$(dirname "$0")" || exit 1
res=0

ng () {
    echo "NG: line $1"
    res=1
}

# normal input
out=$(printf 'Song A,4:32\nSong B,3:58\n' | ./cdlist)
[ "$?" = 0 ] || ng "$LINENO"
[ "$out" = "== Disc 1 ==
01. Song A (4:32)
02. Song B (3:58)
Total: 8:30 / 80:00" ] || ng "$LINENO"

# exactly 80 minutes fits on one disc
out=$(printf 'A,40:00\nB,40:00\n' | ./cdlist)
[ "$(grep -c '== Disc' <<< "$out")" = 1 ] || ng "$LINENO"

# one second over goes to the second disc
out=$(printf 'A,40:00\nB,40:01\n' | ./cdlist)
[ "$(grep -c '== Disc' <<< "$out")" = 2 ] || ng "$LINENO"

# -m option
out=$(printf 'A,40:00\nB,40:00\n' | ./cdlist -m 74)
[ "$(grep -c '== Disc' <<< "$out")" = 2 ] || ng "$LINENO"

# 100 tracks need two discs
out=$(for i in $(seq 100); do echo "T$i,0:10"; done | ./cdlist)
[ "$(grep -c '== Disc' <<< "$out")" = 2 ] || ng "$LINENO"

# title with a comma
out=$(echo 'Hello, World,1:00' | ./cdlist)
grep -q '01. Hello, World (1:00)' <<< "$out" || ng "$LINENO"

# empty input
out=$(printf '' | ./cdlist)
[ "$?" = 0 ] && [ -z "$out" ] || ng "$LINENO"

# bad inputs must fail with no standard output
for bad in 'abc' 'A,1:60' ',1:00' 'A,81:00'; do
    out=$(echo "$bad" | ./cdlist 2>/dev/null)
    [ "$?" = 1 ] && [ -z "$out" ] || ng "$LINENO ($bad)"
done

[ "$res" = 0 ] && echo OK
exit "$res"
