#!/usr/bin/env bash

set -Eeuo pipefail  # ახსნა ნახეთ scripts/README.md-ში

surfer ./run/dump.vcd --command-file surfer.scr
