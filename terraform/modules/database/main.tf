# Security group for the Redis cache
resource "aws_security_group" "redis" {
  name        = "${var.redis_cluster_id}-sg"
  description = "Allow Redis access only from EKS worker nodes"
  vpc_id      = data.aws_subnet.private.vpc_id

  ingress {
    description     = "Redis traffic from EKS worker nodes"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [var.eks_node_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "${var.redis_cluster_id}-sg"
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

# Look up a private subnet to identify the VPC
data "aws_subnet" "private" {
  id = var.private_subnet_ids[0]
}

# Private subnet group for Redis
resource "aws_elasticache_subnet_group" "redis" {
  name        = "${var.redis_cluster_id}-subnet-group"
  description = "Private subnets for StartTech Redis"
  subnet_ids  = var.private_subnet_ids

  tags = {
    Name      = "${var.redis_cluster_id}-subnet-group"
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

# Single-node Redis replication group
resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = var.redis_cluster_id
  description          = "StartTech Redis cache"
  engine               = "redis"
  node_type            = var.redis_node_type
  num_cache_clusters   = 1
  port                 = 6379

  subnet_group_name  = aws_elasticache_subnet_group.redis.name
  security_group_ids = [aws_security_group.redis.id]

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  tags = {
    Name      = var.redis_cluster_id
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}