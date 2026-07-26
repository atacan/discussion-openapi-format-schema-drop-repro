#!/bin/sh

set -eu

REPRO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$REPRO_DIR"

npx --yes openapi-format@1.27.1 \
  --no-sort \
  input.yaml \
  -o output.yaml

if grep -q '^    CreateResponse:' output.yaml; then
  echo "Issue not reproduced: CreateResponse is still present."
  exit 1
fi

echo "Issue reproduced: openapi-format exited successfully, but CreateResponse was dropped."

