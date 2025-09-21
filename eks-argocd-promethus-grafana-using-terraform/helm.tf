# Add Helm releases: ArgoCD and kube-prometheus-stack (Prometheus + Grafana)
resource "helm_release" "argocd" {
  name       = "argocd")
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "5.0.0" # adjust if needed
  namespace  = "argocd"
  create_namespace = true

  values = [
    <<EOF
server:
  service:
    type: LoadBalancer
EOF
  ]

  depends_on = [aws_eks_node_group.ng]
}

resource "helm_release" "kube_prometheus_stack" {
  name       = "kube-prom-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "45.0.0" # adjust if needed
  namespace  = "monitoring"
  create_namespace = true

  values = [
    <<EOF
grafana:
  service:
    type: LoadBalancer
  adminUser: admin
  # adminPassword will be generated; you can override by setting adminPassword value here
prometheus:
  prometheusSpec:
    serviceMonitorSelectorNilUsesHelmValues: false
EOF
  ]

  depends_on = [aws_eks_node_group.ng]
}
