variable "region" {
  description = "AWS region where both VPCs live"
  type        = string
}

variable "name" {
  description = "Name tag / identifier for this peering (used in Name tag)"
  type        = string
}

variable "vpc_a_id" {
  description = "Requester VPC ID (format: vpc-xxxxxxxxxxxxxxxxx)"
  type        = string
}

variable "vpc_a_cidr" {
  description = "Requester VPC CIDR (example: 10.0.100.0/16)"
  type        = string
}

variable "vpc_b_id" {
  description = "Accepter VPC ID (format: vpc-xxxxxxxxxxxxxxxxx)"
  type        = string
}

variable "vpc_b_cidr" {
  description = "Accepter VPC CIDR (example: 10.0.200.0/16)"
  type        = string
}

variable "tags" {
  description = "Optional extra tags to apply"
  type        = map(string)
  default     = {}
}
