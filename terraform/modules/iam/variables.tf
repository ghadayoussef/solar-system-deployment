variable "cluster_role_name" {
  description = "IAM role name for the EKS cluster"
  type        = string
}

variable "node_role_name" {
  description = "IAM role name for EKS worker nodes"
  type        = string
}

variable "tags" {
  description = "Tags to apply to IAM resources"
  type        = map(string)
  default     = {}
}

variable "github_repository" {
  description = "Github Repo"
  type        = string
}

variable "github_branch" {
  description = "Github Branch"
  type        = string
}
