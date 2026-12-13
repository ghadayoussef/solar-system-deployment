variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "enable_ebs_csi_driver" {
  description = "Whether to install the Amazon EBS CSI driver"
  type        = bool
  default     = false
}

variable "ebs_csi_driver_role_arn" {
  description = "IAM role ARN used by the EBS CSI driver's service account"
  type        = string
  default     = null
  nullable    = true
}

variable "tags" {
  description = "Tags applied to EKS add-ons"
  type        = map(string)
  default     = {}
}