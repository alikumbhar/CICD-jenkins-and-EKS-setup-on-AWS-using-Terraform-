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
