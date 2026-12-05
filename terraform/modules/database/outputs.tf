output "redis_cluster_id" {
  description = "Identifier of the Redis replication group"
  value       = aws_elasticache_replication_group.redis.id
}

output "redis_endpoint" {
  description = "Primary endpoint address of the Redis cache"
  value       = aws_elasticache_replication_group.redis.primary_endpoint_address
}

output "redis_port" {
  description = "Port used by the Redis cache"
  value       = aws_elasticache_replication_group.redis.port
}

output "redis_security_group_id" {
  description = "Security group ID attached to Redis"
  value       = aws_security_group.redis.id
}