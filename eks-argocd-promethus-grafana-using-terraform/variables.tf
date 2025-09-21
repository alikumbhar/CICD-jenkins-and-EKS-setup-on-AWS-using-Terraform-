#modify this files on your demand you can add your custom variables
variable "aws_region" {
  description = "AWS region to create resources in"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "demo-eks-cluster"
}

variable "node_group_name" {
  description = "EKS Node Group name"
  type        = string
  default     = "demo-eks-nodes"
}

variable "node_instance_type" {
  description = "EC2 instance type for worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "desired_capacity" {
  description = "Worker nodes desired capacity"
  type        = number
  default     = 2
}

variable "key_name" {
  description = "Name of an existing AWS key pair to allow SSH access (optional)"
  type        = string
  default     = ""
}
