variable "peering_name" {
  description = "Name tag for this peering connection"
  type        = string
}

variable "requester_vpc_id" {
  description = "VPC ID initiating the peering request"
  type        = string
}

variable "requester_cidr" {
  description = "CIDR block of the requester VPC"
  type        = string
}

variable "requester_route_table_id" {
  description = "Route table ID of the requester VPC's public subnet"
  type        = string
}

variable "accepter_vpc_id" {
  description = "VPC ID accepting the peering request"
  type        = string
}

variable "accepter_cidr" {
  description = "CIDR block of the accepter VPC"
  type        = string
}

variable "accepter_route_table_id" {
  description = "Route table ID of the accepter VPC's public subnet"
  type        = string
}