#!/bin/sh
# Build ppc64le/multitoc on a ppc64le host with a static libc.
set -e
python3 gen.py 6000
for f in part0 part1 mutatee; do gcc -O1 -mcmodel=small -c $f.c -o $f.o; done
# Link order matters: part0 fills the first TOC group, so part1 and mutatee
# (with record) land in the second one.
gcc -static part0.o part1.o mutatee.o -o ppc64le/multitoc
rm -f part0.c part1.c part0.o part1.o mutatee.o
