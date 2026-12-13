variable "name" {
  description = "Prefix used in the Name tag of every resource (e.g. \"dev-eks\")"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name, used in the kubernetes.io/cluster/<name> subnet tag"
  type        = string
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
}

variable "public_subnet_cidrs" {
  description = "One CIDR per AZ for the public subnets (load balancers, NAT gateway)"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "One CIDR per AZ for the private subnets (worker nodes)"
  type        = list(string)
}

variable "tags" {
  description = "Extra tags added to every resource"
  type        = map(string)
  default     = {}
}