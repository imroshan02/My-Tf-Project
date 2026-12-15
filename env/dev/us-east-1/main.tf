module "vpc" {
  source = "../../../modules/vpc"

  name       = "${var.env}-us-east-1"
  cidr_block = var.cidr_block
  az_count   = var.az_count
  nat_mode   = var.nat_mode
}