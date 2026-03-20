output "vpc_peering_connection_id" {
  description = "ID of the VPC peering connection"
  value       = aws_vpc_peering_connection_accepter.accepter.id
}

output "vpc_a_route_table_ids" {
  description = "Route table IDs updated in VPC A"
  value       = data.aws_route_tables.vpc_a.ids
}

output "vpc_b_route_table_ids" {
  description = "Route table IDs updated in VPC B"
  value       = data.aws_route_tables.vpc_b.ids
}

