variable "region" {
  description = "Project region"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Prefix used in the Name tag of every resource (e.g. \"dev-eks\")"
  type        = string
  default     = "stage-eks"
}

variable "cluster_name" {
  description = "EKS cluster name, used in the kubernetes.io/cluster/<name> subnet tag"
  type        = string
  default     = "stage-eks"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability zones to use (EKS needs at least 2)"
  type        = list(string)

  validation {
    condition     = length(var.azs) >= 2
    error_message = "EKS requires subnets in at least 2 availability zones."
  }
  default = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "One CIDR per AZ for the public subnets (load balancers, NAT gateway)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "One CIDR per AZ for the private subnets (worker nodes)"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "tags" {
  description = "Extra tags added to every resource"
  type        = map(string)
  default = {
    Project     = "eks-learning"
    Environment = "staging"
    ManagedBy   = "terraform"
  }
}

variable "name_prefix" {
  description = "Prefix for the IAM role names (e.g. \"dev-eks\")"
  type        = string
  default     = "staging-eks"
}

# --------------------------------
# IAM
# --------------------------------


variable "cluster_role_name" {
  description = "Cluster role name (Control plane role name)"
  type        = string
  default     = "solar-system-eks-cluster-role"
}


variable "node_role_name" {
  description = "Worker node role name (Control plane role name)"
  type        = string
  default     = "solar-system-eks-node-role"
}

variable "github_repository" {
  description = "Github Repo"
  type        = string
  default     = "ghadayoussef/solar-system-deployment"
}

variable "github_owner_id" {
  description = "Numeric ID of the GitHub account that owns the repo (part of the OIDC sub claim)"
  type        = string
  default     = "20142361"
}

variable "github_repository_id" {
  description = "Numeric ID of the GitHub repository (part of the OIDC sub claim)"
  type        = string
  default     = "1483907250"
}

variable "github_branch" {
  description = "Github Branch"
  type        = string
  default     = "main"
}

# --------------------------------
# EKS
# --------------------------------

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.36"
}

variable "endpoint_public_access" {
  description = "Allow access to the Kubernetes API through a public endpoint"
  type        = bool
  default     = true
}

variable "endpoint_private_access" {
  description = "Allow access to the Kubernetes API from inside the VPC"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public Kubernetes API endpoint"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enabled_cluster_log_types" {
  description = "EKS control plane log types to send to CloudWatch (api, audit, authenticator, controllerManager, scheduler)"
  type        = list(string)
  default     = []
}

# --------------------------------
# Node group
# --------------------------------

variable "node_group_name" {
  description = "Name of the EKS managed node group"
  type        = string
  default     = "solar-system-nodes"
}

variable "node_instance_types" {
  description = "EC2 instance types for the worker nodes"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_capacity_type" {
  description = "ON_DEMAND or SPOT"
  type        = string
  default     = "ON_DEMAND"
}

variable "node_disk_size" {
  description = "Disk size in GiB for each worker node"
  type        = number
  default     = 20
}

variable "node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "node_labels" {
  description = "Kubernetes labels applied to the worker nodes"
  type        = map(string)
  default     = {}
}
