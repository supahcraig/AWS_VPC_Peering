output "vpc_peering_connection_id" {
  description = "ID of the VPC peering connection"
  value       = module.vpc_peering.vpc_peering_connection_id
}

output "vpc_a" {
  description = "VPC A (requester) — CIDR and route tables updated by this peering"
  value = {
    id               = var.vpc_a_id
    cidr             = module.vpc_peering.vpc_a_cidr
    route_table_ids  = module.vpc_peering.vpc_a_route_table_ids
  }
}

output "vpc_b" {
  description = "VPC B (accepter) — CIDR and route tables updated by this peering"
  value = {
    id               = var.vpc_b_id
    cidr             = module.vpc_peering.vpc_b_cidr
    route_table_ids  = module.vpc_peering.vpc_b_route_table_ids
  }
}
