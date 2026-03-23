variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1" # Франкфурт (ближе к нам)
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "production-eks-cluster"
}