variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "frontend_bucket_name" {
  description = "Globally unique name for the frontend S3 bucket"
  type        = string
}

variable "ecr_repository_name" {
  description = "Name of the backend ECR repository"
  type        = string
  default     = "starttech-backend-api"
}

variable "image_retention_count" {
  description = "Number of recent container images to retain"
  type        = number
  default     = 10
}
