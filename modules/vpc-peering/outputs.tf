output "vpc_peering_connection_id" {
  description = "ID of the VPC peering connection"
  value       = aws_vpc_peering_connection_accepter.accepter.id
}

output "vpc_a_cidr" {
  description = "CIDR block of VPC A (looked up from VPC ID)"
  value       = data.aws_vpc.vpc_a.cidr_block
}

output "vpc_b_cidr" {
  description = "CIDR block of VPC B (looked up from VPC ID)"
  value       = data.aws_vpc.vpc_b.cidr_block
}

output "vpc_a_route_table_ids" {
  description = "Route table IDs updated in VPC A"
  value       = data.aws_route_tables.vpc_a.ids
}

output "vpc_b_route_table_ids" {
  description = "Route table IDs updated in VPC B"
  value       = data.aws_route_tables.vpc_b.ids
}

