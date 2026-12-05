output "vpc_id" {
  description = "StartTech VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "StartTech public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "StartTech private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS Kubernetes API endpoint"
  value       = module.eks.cluster_endpoint
}

output "ecr_repository_url" {
  description = "Backend ECR repository URL"
  value       = module.storage.ecr_repository_url
}

output "frontend_bucket_name" {
  description = "Private frontend S3 bucket name"
  value       = module.storage.frontend_bucket_name
}

output "redis_endpoint" {
  description = "Redis cache endpoint"
  value       = module.database.redis_endpoint
}

output "alb_dns_name" {
  description = "Backend Application Load Balancer DNS name"
  value       = module.cdn.alb_dns_name
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = module.cdn.cloudfront_domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.cdn.cloudfront_distribution_id
}