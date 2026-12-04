module "vpc" {
    source = "./modules/vpc"
    # name_prefix= ""
    # region = var.region
    # vpc_cidr = var.vpc_cidr
    # azs = var.azs
    # public_subnets_cidrs = var.public_subnets_cidrs
    # private_subnets_cidrs = var.private_subnets_cidrs
    # create_nat_per_az = var.create_nat_per_az
}