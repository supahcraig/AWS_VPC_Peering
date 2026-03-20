variable "region" {
  description = "AWS region where both VPCs live"
  type        = string
}

variable "name" {
  description = "Name tag / identifier for this peering"
  type        = string
}

variable "vpc_a_id" {
  description = "Requester VPC ID (format: vpc-xxxxxxxxxxxxxxxxx)"
  type        = string
}

variable "vpc_a_cidr" {
  description = "Requester VPC CIDR (format: 10.0.0.0/16)"
  type        = string
}

variable "vpc_b_id" {
  description = "Accepter VPC ID (format: vpc-xxxxxxxxxxxxxxxxx)"
  type        = string
}

variable "vpc_b_cidr" {
  description = "Accepter VPC CIDR (format: 10.1.0.0/16)"
  type        = string
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}

