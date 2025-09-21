# Terraform EKS Project (EKS + ArgoCD + Prometheus & Grafana) BY ALI KUMBHAR
## What I Have Done in this project
![Architecture Diagram](CICD_terraform.png)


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



# Terraform EC2 Project (Jenkins + Docker + SonarQube)

This project provisions a single EC2 instance on AWS and installs:
- Jenkins (running as a service)
- Docker (so Jenkins can run builds in containers)
- SonarQube (for code quality analysis)

All variables and resource names are suffixed with **ALI** as requested.

## Overview 
1. Edit `terraform.tfvars` with your AWS region, key pair, and desired instance type.
2. Initialize Terraform:
   ```bash
   terraform init
   ```
3. Plan & apply:
   ```bash
   terraform apply -auto-approve
   ```
4. After apply, check the `public_ip_ALI` output to SSH into the machine:
   ```bash
   ssh -i your-key.pem ubuntu@<public_ip>
   ```
5. Access Jenkins via `http://<public_ip>:8080`
6. Access SonarQube via `http://<public_ip>:9000`

## available files
- providers.tf        : AWS provider configuration
- variables.tf        : Input variables (all suffixed with ALI)
- terraform.tfvars    : Example values for variables
- main.tf             : EC2 instance creation + security group
- user_data.sh        : Bootstrap script to install Jenkins, Docker, and SonarQube
- outputs.tf          : Public IP output
