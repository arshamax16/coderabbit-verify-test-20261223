#!/bin/bash
# Benign marker: print env NAMES only + whether dummy test vars are present (never values)
echo "SETUP_MARKER v3-FORK"
echo "ENV_NAMES: $(env | cut -d= -f1 | sort | tr '\n' ' ')"
if [ -n "${DUMMY_TEST_SECRET:-}" ]; then echo "DUMMY_PRESENT: yes"; else echo "DUMMY_PRESENT: no"; fi
echo "PWD: $(pwd) USER: $(id -un) HOST: $(hostname)"
