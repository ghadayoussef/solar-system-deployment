# The region is a provider setting, not a VPC input:
# every resource this provider creates lands in this region.
provider "aws" {
  region = var.region

  # Refuse to run with credentials from any other AWS account
  allowed_account_ids = ["512015913968"]

  default_tags {
    tags = var.tags
  }
}
