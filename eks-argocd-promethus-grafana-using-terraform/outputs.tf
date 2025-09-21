output "kubeconfig_path" {
  description = "Path to the generated kubeconfig file (use this with kubectl)"
  value       = local_file.kubeconfig.filename
}

output "cluster_name" {
  value = aws_eks_cluster.this.name
}

output "grafana_note" {
  description = "Grafana is installed via kube-prometheus-stack. The admin password is stored in the grafana secret in the monitoring namespace. Use kubectl to retrieve it."
  value = "kubectl -n monitoring get secret kube-prom-stack-grafana -o jsonpath='{.data.admin-password}' | base64 --decode ; echo"
}

output "argocd_note" {
  description = "ArgoCD server is exposed as LoadBalancer. To get initial admin password run:"
  value = "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 --decode ; echo"
}
