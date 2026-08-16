# ---------------------------------------------------------
# Terraform Configuration
# ---------------------------------------------------------

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}


# ---------------------------------------------------------
# AWS Provider
# ---------------------------------------------------------

provider "aws" {
  region = var.aws_region
}


# ---------------------------------------------------------
# Network Module
# ---------------------------------------------------------

module "network" {
  source = "./modules/network"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  admin_cidr          = var.admin_cidr
}


# ---------------------------------------------------------
# Compute Module
# ---------------------------------------------------------

module "compute" {
  source = "./modules/compute"

  vpc_id                = module.network.vpc_id
  public_subnet_id      = module.network.public_subnet_id
  private_subnet_id     = module.network.private_subnet_id
  web_security_group_id = module.network.web_security_group_id
  db_security_group_id  = module.network.db_security_group_id

  web_count = var.web_count
  key_name  = var.key_name
}