terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">= 2.0"
    }
  }
  required_version = ">= 1.2.0"
}

provider "aws" {
  region = var.aws_region
}

# The kubernetes and helm providers are configured later using the generated kubeconfig file path (output by EKS)
provider "kubernetes" {
  config_path = local.kubeconfig_path
  load_config_file = true
}

provider "helm" {
  kubernetes {
    config_path = local.kubeconfig_path
  }
}
