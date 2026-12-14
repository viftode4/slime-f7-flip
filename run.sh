#!/bin/bash
# run.sh N...: seeded flip-graph on GF(128) (f:83), target 21, one process per N
cc -O3 -o flip flip.c -lm || exit 3
for N in "$@"; do
 sed -n "${N}p" corpus.txt | tr ' ' '\n' | paste -d' ' - - - > seed.$N.txt
 timeout 2400 ./flip 7 f:83 21 $N 1e12 30000 seed.$N.txt > out.$N.txt 2>&1 &
done
wait
for N in "$@"; do echo "seed $N: $(grep -o 'rank [0-9]*' out.$N.txt | tail -1)"; grep -q 'rank 21' out.$N.txt && cat out.$N.txt seed.$N.txt | tail -40; done
