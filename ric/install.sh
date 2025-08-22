#!/usr/bin/env bash
set -euo pipefail

NAMESPACE=${NAMESPACE:-ricplt}
VALUES_FILE="$(cd "$(dirname "$0")" && pwd)/values/values.yaml"

kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

if ! helm repo list | grep -q "o-ran-sc"; then
  helm repo add o-ran-sc https://o-ran-sc.github.io/helm-charts
fi
helm repo update

echo "Installing RIC platform into namespace $NAMESPACE"
helm upgrade --install ric-plt o-ran-sc/ric-plt -n "$NAMESPACE" -f "$VALUES_FILE"

kubectl -n "$NAMESPACE" get pods



