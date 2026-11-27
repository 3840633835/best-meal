#!/bin/sh
# Determinism check: running main.py twice into two fresh output dirs
# must produce byte-identical entry.txt files.
set -e
cd "$(dirname "$0")"
rm -rf /tmp/bm-det-a /tmp/bm-det-b
mkdir -p /tmp/bm-det-a /tmp/bm-det-b
MAKEFUN_OUTPUT_DIR=/tmp/bm-det-a python3 main.py
MAKEFUN_OUTPUT_DIR=/tmp/bm-det-b python3 main.py
cmp /tmp/bm-det-a/entry.txt /tmp/bm-det-b/entry.txt
cmp /tmp/bm-det-a/entry.txt entry.txt
echo "determinism PASS"
