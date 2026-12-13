variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.36"
}

variable "cluster_role_arn" {
  description = "ARN of the IAM role used by the EKS control plane"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs from the VPC module"
  type        = list(string)
}

variable "endpoint_public_access" {
  description = "Allow access to the Kubernetes API through a public endpoint"
  type        = bool
  default     = true
}

variable "endpoint_private_access" {
  description = "Allow access to the Kubernetes API through a private endpoint"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to access the public Kubernetes API endpoint"
  type        = list(string)
}

variable "github_actions_role_arn" {
  description = "IAM role ARN assumed by GitHub Actions"
  type        = string
}

variable "enabled_cluster_log_types" {
  description = "EKS control plane log types to enable"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to EKS resources"
  type        = map(string)
  default     = {}
}