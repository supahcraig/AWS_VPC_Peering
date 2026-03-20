locals {
  common_tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}

# --- VPC peering connection (requester) ---

resource "aws_vpc_peering_connection" "this" {
  vpc_id      = var.vpc_a_id
  peer_vpc_id = var.vpc_b_id
  peer_region = var.region

  tags = local.common_tags
}

# --- Accept the peering (same account, same region) ---

resource "aws_vpc_peering_connection_accepter" "accepter" {
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id
  auto_accept               = true

  tags = local.common_tags
}

# --- Peering connection options (DNS resolution, etc.) ---

resource "aws_vpc_peering_connection_options" "options" {
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.accepter.id

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }
}

# --- VPC details (CIDR lookup) ---

data "aws_vpc" "vpc_a" {
  id = var.vpc_a_id
}

data "aws_vpc" "vpc_b" {
  id = var.vpc_b_id
}

# --- Route tables for VPC A ---

data "aws_route_tables" "vpc_a" {
  filter {
    name   = "vpc-id"
    values = [var.vpc_a_id]
  }
}

# --- Route tables for VPC B ---

data "aws_route_tables" "vpc_b" {
  filter {
    name   = "vpc-id"
    values = [var.vpc_b_id]
  }
}

# --- Routes from VPC A to VPC B ---

resource "aws_route" "vpc_a_to_b" {
  for_each = toset(data.aws_route_tables.vpc_a.ids)

  route_table_id            = each.value
  destination_cidr_block    = data.aws_vpc.vpc_b.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.accepter.id

  depends_on = [
    aws_vpc_peering_connection_accepter.accepter
  ]
}

# --- Routes from VPC B to VPC A ---

resource "aws_route" "vpc_b_to_a" {
  for_each = toset(data.aws_route_tables.vpc_b.ids)

  route_table_id            = each.value
  destination_cidr_block    = data.aws_vpc.vpc_a.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.accepter.id

  depends_on = [
    aws_vpc_peering_connection_accepter.accepter
  ]
}

