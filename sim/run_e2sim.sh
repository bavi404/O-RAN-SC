#!/usr/bin/env bash
set -euo pipefail

KONG_HOST=${KONG_HOST:-127.0.0.1}
KONG_PORT=${KONG_PORT:-30080}

echo "This is a placeholder. Build and run E2Sim container pointing to ${KONG_HOST}:${KONG_PORT}."
echo "Example: docker run --rm -e E2TERM_IP=${KONG_HOST} -e E2TERM_PORT=${KONG_PORT} o-ran-sc/sim-e2sim:latest"



