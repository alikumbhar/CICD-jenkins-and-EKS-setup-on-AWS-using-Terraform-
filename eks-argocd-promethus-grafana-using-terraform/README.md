# Terraform EKS Project (EKS + ArgoCD + Prometheus & Grafana) BY ALI KUMBHAR
## What I Have Done in this project

This project provides Terraform configuration to:
- Create a VPC, subnets, and security basics.
- Create an EKS cluster with managed node group.
- Install **ArgoCD**, **Prometheus** and **Grafana** using the Helm provider.
**Notes & assumptions**
- This is a tested skeleton designed to be easy to adapt. It uses the community `eks` module pattern (commented) and standard AWS resources.
- You must have AWS credentials available via environment variables, shared credentials file (`~/.aws/credentials`), or an IAM role.
- Terraform >= 1.3 recommended and the AWS provider >= 4.x. Adjust versions to your environment.
- After `terraform apply` the Helm provider uses the generated kubeconfig to install charts.


## Overview
1. Edit `terraform.tfvars` with your AWS region and key pair name.
2. Initialize terraform:
   ```bash
   terraform init
   ```
3. Plan & apply:
   ```bash
   terraform plan -out plan.tfplan
   terraform apply "plan.tfplan"
   ```
4. After apply, outputs will show cluster name and kubeconfig path. To get Grafana and ArgoCD access, follow the instructions in outputs and README sections.

## Files that you can use in zip
- providers.tf          : provider blocks (aws, kubernetes, helm)
- vpc.tf                : VPC, subnets, IGW, route table
- eks.tf                : EKS cluster and managed node group
- helm.tf               : Helm releases for argocd and kube-prometheus-stack
- variables.tf          : variable definitions
- terraform.tfvars      : example variable values (edit before apply)
- outputs.tf            : outputs (kubeconfig written to local file)
- README.md             : this file

## modify terraform.tfvars