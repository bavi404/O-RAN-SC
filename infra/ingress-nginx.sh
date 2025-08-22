#!/usr/bin/env bash
set -euo pipefail

NAMESPACE=ingress-nginx

kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

kubectl -n ${NAMESPACE} rollout status deploy/ingress-nginx-controller --timeout=180s

kubectl get svc -n ${NAMESPACE}



