output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Kubernetes API server endpoint"
  value       = module.eks.cluster_endpoint
}

output "github_actions_role_arn" {
  description = "IAM role ARN that GitHub Actions assumes to deploy to the cluster"
  value       = module.iam.github_actions_role_arn
}

data "aws_caller_identity" "current" {}

output "aws_account_id" {
  description = "AWS account Terraform is running in"
  value       = data.aws_caller_identity.current.account_id
}
