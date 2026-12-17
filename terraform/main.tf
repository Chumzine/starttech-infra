module "networking" {
  source = "./modules/networking"

  project_name       = var.project_name
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}

module "eks" {
  source = "./modules/eks"

  project_name            = var.project_name
  cluster_name            = var.cluster_name
  cluster_version         = var.cluster_version
  github_actions_role_arn = "arn:aws:iam::685394895262:role/StartTechGitHubActionsRole"
  private_subnet_ids      = module.networking.private_subnet_ids
  vpc_id                  = module.networking.vpc_id

  node_instance_type = "t3.medium"
  desired_size       = 2
  min_size           = 2
  max_size           = 2
}

module "storage" {
  source = "./modules/storage"

  project_name          = var.project_name
  frontend_bucket_name  = var.frontend_bucket_name
  ecr_repository_name   = var.ecr_repository_name
  image_retention_count = 10
}

module "database" {
  source = "./modules/database"

  project_name               = var.project_name
  private_subnet_ids         = module.networking.private_subnet_ids
  eks_node_security_group_id = module.eks.worker_node_security_group_id

  redis_node_type  = "cache.t3.micro"
  redis_cluster_id = "starttech-redis"
}

module "cdn" {
  source = "./modules/cdn"

  project_name = var.project_name

  vpc_id            = module.networking.vpc_id
  public_subnet_ids = module.networking.public_subnet_ids

  node_group_autoscaling_group_names = module.eks.node_group_autoscaling_group_names
  eks_cluster_security_group_id      = module.eks.cluster_security_group_id

  frontend_bucket_name                 = module.storage.frontend_bucket_name
  frontend_bucket_arn                  = module.storage.frontend_bucket_arn
  frontend_bucket_regional_domain_name = module.storage.frontend_bucket_regional_domain_name
}