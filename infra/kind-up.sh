#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="ric"
KIND_VERSION=${KIND_VERSION:-"v0.23.0"}
K8S_VERSION=${K8S_VERSION:-"v1.28.9"}

cat > /tmp/kind-config.yaml <<'YAML'
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: ric
nodes:
- role: control-plane
  kubeadmConfigPatches:
  - |
    kind: InitConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        node-labels: "ingress-ready=true"
  extraPortMappings:
  - containerPort: 30080
    hostPort: 30080
    protocol: TCP
  - containerPort: 30443
    hostPort: 30443
    protocol: TCP
YAML

if ! command -v kind >/dev/null 2>&1; then
  echo "kind not found. Install from https://kind.sigs.k8s.io/" >&2
  exit 1
fi

if kind get clusters | grep -qx "$CLUSTER_NAME"; then
  echo "kind cluster '$CLUSTER_NAME' already exists. Skipping creation."
else
  kind create cluster --name "$CLUSTER_NAME" --image "kindest/node:${K8S_VERSION}" --config /tmp/kind-config.yaml
fi

kubectl cluster-info --context kind-${CLUSTER_NAME}
kubectl get nodes -o wide


