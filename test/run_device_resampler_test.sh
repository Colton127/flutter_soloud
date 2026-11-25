#!/bin/bash
# Build and run the standalone tests for the output device's rate converter
# (soloud_miniaudio_resampler.h): a 48 kHz engine into a device at 44.1 kHz
# and other rates, through miniaudio's own device path on a custom backend.
# Needs no audio hardware. Built with AddressSanitizer, as the bus tests are.

set -e

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

OUT="${TMPDIR:-/tmp}/device_resampler_test"

c++ -std=c++17 -O1 -g -Wall -pthread \
    -fsanitize=address -fno-omit-frame-pointer \
    -o "$OUT" \
    test/device_resampler_test.cpp \
    -ldl -lm

"$OUT"
