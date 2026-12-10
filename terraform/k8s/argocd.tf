resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "10.20.9"
  namespace        = "argocd"
  create_namespace = true

  set = [
    { name = "dex.enabled", value = "false" },
    { name = "notifications.enabled", value = "false" },
  ]
}