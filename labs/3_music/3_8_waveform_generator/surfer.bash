#!/usr/bin/env bash

set -Eeuo pipefail  # მნიშვნელობის ნახვას შეძლებთ scripts/README.md-ში

surfer ./run/dump.vcd --command-file surfer.scr
