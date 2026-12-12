#!/usr/bin/env bash
# Local setup: kind cluster + Argo CD + the sample app via GitOps.
# Requires: docker, kind, kubectl, terraform. Run from the repo root.
set -euo pipefail

echo "==> Creating kind cluster (skips if it exists)"
kind get clusters | grep -q '^spp$' || kind create cluster --config kind/cluster.yaml

echo "==> Installing platform with Terraform (Kyverno, Argo CD, namespace, etc.)"
terraform -chdir=terraform/k8s init
terraform -chdir=terraform/k8s apply -auto-approve

echo "==> Registering the app with Argo CD"
kubectl apply -f argocd/application.yaml

echo "==> Argo CD admin password:"
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo
echo "UI: kubectl port-forward svc/argocd-server -n argocd 8443:443 -> http://localhost:8443"
echo "App: kubectl -n spp-app port-forward svc/secure-platform-pipeline 8080:8080"