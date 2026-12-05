variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the Redis deployment"
  type        = list(string)
}

variable "eks_node_security_group_id" {
  description = "Security group ID associated with EKS worker nodes"
  type        = string
}

variable "redis_node_type" {
  description = "ElastiCache Redis node instance type"
  type        = string
  default     = "cache.t3.micro"
}

variable "redis_cluster_id" {
  description = "Identifier for the Redis cache cluster"
  type        = string
  default     = "starttech-redis"
}
