#Provider
provider "aws" {
  region = var.aws_region
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.67.0"
    }
  }
}

locals {
  env = var.env
}

#Variables 

module "vpc" {
  source = "./modules"


  aws_region                = var.aws_region
  env                       = var.env
  vpc_cidr_block            = var.vpc_cidr_block
  vpc_name                  = "${local.env}-${var.vpc_name}"
  igw_name                  = "${local.env}-${var.igw_name}"
  public_subnet_count       = var.public_subnet_count
  public_subnet_cidr_block  = var.public_subnet_cidr_block
  availability_zones        = var.availability_zones
  public_subnet_name        = "${local.env}-${var.public_subnet_name}"
  private_subnet_count      = var.private_subnet_count
  private_subnet_cidr_block = var.private_subnet_cidr_block
  private_subnet_name       = "${local.env}-${var.private_subnet_name}"
  public_route_table_name   = "${local.env}-${var.public_route_table_name}"
  private_route_table_name  = "${local.env}-${var.private_route_table_name}"
  eip_name                  = "${local.env}-${var.eip_name}"
  nat_gateway_name          = "${local.env}-${var.nat_gateway_name}"
}



module "ecs" {
  source = "./ecs"

  # Networking information
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids

  aws_region             = var.aws_region
  ecs_cluster_name       = var.ecs_cluster_name
  frontend_containerPort = var.frontend_containerPort
  frontend_image_name    = var.frontend_image_name
  backend_containerPort  = var.backend_containerPort
  backend_image_name     = var.backend_image_name
  frontend_desired_count = var.frontend_desired_count
  backend_desired_count  = var.backend_desired_count

  env             = var.env
  alb_name        = var.alb_name
  frontend_alb_tg = var.frontend_alb_tg
  backend_alb_tg  = var.backend_alb_tg
}
