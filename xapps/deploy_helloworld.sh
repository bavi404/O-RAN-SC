#!/usr/bin/env bash
set -euo pipefail

NAMESPACE=${NAMESPACE:-ricxapp}
kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

# Placeholder: if official chart exists, use it. Otherwise deploy via DMS when available.
echo "HelloWorld xApp deployment is repository-specific. Add helm/xappmgr commands here."



