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

variable "vpc_b_id" {
  description = "Accepter VPC ID (format: vpc-xxxxxxxxxxxxxxxxx)"
  type        = string
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}

