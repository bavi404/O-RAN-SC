#!/usr/bin/env bash
set -euo pipefail

OUT_DIR=$(cd "$(dirname "$0")/.." && pwd)/docs
mkdir -p "$OUT_DIR"

date > "$OUT_DIR/timestamp.txt"
kubectl version -o yaml > "$OUT_DIR/kubectl_version.yaml" || true
kubectl get nodes -o wide > "$OUT_DIR/nodes.txt" || true
kubectl get pods -A -o wide > "$OUT_DIR/pods.txt" || true
kubectl get svc -A -o wide > "$OUT_DIR/services.txt" || true
kubectl get ingress -A -o wide > "$OUT_DIR/ingress.txt" || true
helm ls -A > "$OUT_DIR/helm_releases.txt" || true

echo "Evidence captured under $OUT_DIR"



