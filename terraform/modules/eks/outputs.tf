output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "Endpoint for the EKS Kubernetes API server"
  value       = aws_eks_cluster.this.endpoint
}

output "cluster_certificate_authority_data" {
  description = "Certificate authority data for the EKS cluster"
  value       = aws_eks_cluster.this.certificate_authority[0].data
}

output "cluster_security_group_id" {
  description = "Security group created for the EKS cluster"
  value       = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
}

output "node_group_name" {
  description = "Name of the managed EKS node group"
  value       = aws_eks_node_group.this.node_group_name
}

output "node_group_arn" {
  description = "ARN of the managed EKS node group"
  value       = aws_eks_node_group.this.arn
}
output "node_group_autoscaling_group_names" {
  description = "Auto Scaling Group names managed by the EKS node group"
  value = [
    for asg in aws_eks_node_group.this.resources[0].autoscaling_groups :
    asg.name
  ]
}

output "worker_node_security_group_id" {
  description = "Security group attached to EKS worker nodes"
  value       = aws_security_group.worker_nodes.id
}
