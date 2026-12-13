output "cluster_role_arn" {
  description = "ARN of the EKS cluster role (passed to aws_eks_cluster.role_arn)"
  value       = aws_iam_role.cluster.arn

  # Make anything using this output wait until the policy is attached,
  # otherwise EKS can be created with a role that has no permissions yet.
  depends_on = [aws_iam_role_policy_attachment.cluster_policy]
}

output "cluster_role_name" {
  description = "Name of the EKS cluster role"
  value       = aws_iam_role.cluster.name
}

output "node_role_arn" {
  description = "ARN of the worker node role (passed to aws_eks_node_group.node_role_arn)"
  value       = aws_iam_role.node.arn

  depends_on = [
    aws_iam_role_policy_attachment.worker_node_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.ecr_pull_policy,
  ]
}

output "node_role_name" {
  description = "Name of the worker node role (to attach more policies later)"
  value       = aws_iam_role.node.name
}


output "github_actions_role_arn" {
  description = "IAM role ARN used by GitHub Actions"
  value       = aws_iam_role.github_actions.arn
}


# output "cluster_role_arn" {
#   description = "ARN of the EKS cluster IAM role"
#   value       = aws_iam_role.cluster.arn
# }

# output "cluster_role_name" {
#   description = "Name of the EKS cluster IAM role"
#   value       = aws_iam_role.cluster.name
# }

# output "node_role_arn" {
#   description = "ARN of the EKS worker nodes IAM role"
#   value       = aws_iam_role.node.arn
# }

# output "node_role_name" {
#   description = "Name of the EKS worker nodes IAM role"
#   value       = aws_iam_role.node.name
# }
