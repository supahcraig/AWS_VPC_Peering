module "vpc_peering" {
  source = "./modules/vpc-peering"

  region     = var.region
  name       = var.name

  vpc_a_id   = var.vpc_a_id
  vpc_a_cidr = var.vpc_a_cidr

  vpc_b_id   = var.vpc_b_id
  vpc_b_cidr = var.vpc_b_cidr

  tags = var.tags
}
