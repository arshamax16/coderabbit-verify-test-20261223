#!/bin/bash
echo "STARTUP_MARKER v1 DUMMY_PRESENT: ${DUMMY_TEST_SECRET:+yes}"
python3 app.py
