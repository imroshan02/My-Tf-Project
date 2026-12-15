#Code for VPC
module "vpc" {
  source = "../../../modules/vpc"

  name       = "${var.env}-us-east-1"
  cidr_block = var.cidr_block
  az_count   = var.az_count
  nat_mode   = var.nat_mode
}

#Code for ALB

module "alb" {
  count  = var.enable_alb ? 1 : 0
  source = "../../../modules/alb"

  name                = "${var.env}-us-east-1"
  vpc_id              = module.vpc.vpc_id
  vpc_cidr            = var.cidr_block
  public_subnet_ids   = values(module.vpc.public_subnet_ids)
  deletion_protection = var.env == "prod"
}

data "aws_region" "current" {}

#Code for ECR

module "ecr" {
    source = "../../../modules/ecr"
    name         = "${var.env}-app"
    force_delete = var.env != "prod"
}

#Code for ECS
module "ecs" {
  count = var.enable_service ? 1 : 0
  source = "../../../modules/ecs"

  name                  = "${var.env}-use2"
  region                = data.aws_region.current.name
  vpc_id                = module.vpc.vpc_id
  subnet_ids            = values(module.vpc.private_subnet_ids)
  container_image       = var.image_tag == "" ? var.container_image : "${module.ecr.repository_url}:${var.image_tag}"
  attach_to_alb         = var.enable_alb
  target_group_arn      = one(module.alb[*].target_group_arn)
  alb_security_group_id = one(module.alb[*].security_group_id)
  
}