#!/usr/bin/env bash

set -Eeuo pipefail  # ახსნა ნახეთ scripts/README.md-ში

cd $(dirname "$0")
. ./scripts/steps/01_clean_all.source_bash
