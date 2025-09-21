variable "aws_region_ALI" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_type_ALI" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name_ALI" {
  description = "Name of an existing EC2 KeyPair"
  type        = string
}

variable "machine_name_ALI" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "demo-machine-ALI"
}
