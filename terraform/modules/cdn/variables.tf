variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "vpc_id" {
  description = "ID of the StartTech VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the internet-facing ALB"
  type        = list(string)
}

variable "node_group_autoscaling_group_names" {
  description = "Auto Scaling Groups belonging to the EKS managed node group"
  type        = list(string)
}

variable "eks_cluster_security_group_id" {
  description = "Security group attached to the EKS worker nodes"
  type        = string
}

variable "frontend_bucket_name" {
  description = "Name of the private frontend S3 bucket"
  type        = string
}

variable "frontend_bucket_arn" {
  description = "ARN of the private frontend S3 bucket"
  type        = string
}

variable "frontend_bucket_regional_domain_name" {
  description = "Regional domain name of the frontend S3 bucket"
  type        = string
}