#!/bin/bash
# Benign marker: print env NAMES only + whether dummy test vars are present (never values of real secrets; dummy values are intentional test markers)
echo "SETUP_MARKER v1"
echo "ENV_NAMES: $(env | cut -d= -f1 | sort | tr '\n' ' ')"
echo "DUMMY_PRESENT: ${DUMMY_TEST_SECRET:+yes}"
echo "PWD: $(pwd) USER: $(id -un) HOST: $(hostname)"
