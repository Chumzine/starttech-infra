variable "aws_region" {
  description = "AWS region for StartTech infrastructure"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "starttech"
}

variable "vpc_cidr" {
  description = "CIDR block for the StartTech VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability Zones for the infrastructure"
  type        = list(string)
  default     = ["eu-north-1a", "eu-north-1b"]
}

variable "cluster_name" {
  description = "Name of the Amazon EKS cluster"
  type        = string
  default     = "starttech-cluster"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.34"
}

variable "frontend_bucket_name" {
  description = "Globally unique S3 bucket name for the frontend"
  type        = string
}

variable "ecr_repository_name" {
  description = "ECR repository name for the backend API"
  type        = string
  default     = "starttech-backend-api"
}
