module "vpc" {
  source = "./modules/vpc"
  #   region               = var.region
  name                 = var.name
  cluster_name         = var.cluster_name
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = var.tags
}

# module "iam" {
#   source = "./modules/iam"

#   name_prefix                 = var.name_prefix
#   node_additional_policy_arns = var.node_additional_policy_arns
# }


module "iam" {
  source = "./modules/iam"

  cluster_role_name = var.cluster_role_name
  node_role_name    = var.node_role_name

  github_repository    = var.github_repository # "ghadayoussef/solar-system-deployment"
  github_branch        = var.github_branch
  github_owner_id      = var.github_owner_id
  github_repository_id = var.github_repository_id # "main"
  tags                 = var.tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  # From the other modules
  cluster_role_arn        = module.iam.cluster_role_arn
  private_subnet_ids      = module.vpc.private_subnet_ids
  github_actions_role_arn = module.iam.github_actions_role_arn

  endpoint_public_access    = var.endpoint_public_access
  endpoint_private_access   = var.endpoint_private_access
  public_access_cidrs       = var.public_access_cidrs
  enabled_cluster_log_types = var.enabled_cluster_log_types

  tags = var.tags
}

module "node_group" {
  source = "./modules/node-group"

  # From the other modules
  cluster_name       = module.eks.cluster_name # waits for the cluster to exist
  node_role_arn      = module.iam.node_role_arn
  private_subnet_ids = module.vpc.private_subnet_ids

  node_group_name = var.node_group_name
  instance_types  = var.node_instance_types
  capacity_type   = var.node_capacity_type
  disk_size       = var.node_disk_size

  desired_size = var.node_desired_size
  min_size     = var.node_min_size
  max_size     = var.node_max_size

  labels = var.node_labels

  tags = var.tags
}

module "eks_addons" {
  source                = "./modules/eks-addons"
  cluster_name          = module.eks.cluster_name
  enable_ebs_csi_driver = false
  tags                  = var.tags
  depends_on = [
    module.node_group
  ]
}