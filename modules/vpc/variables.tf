variable "vpc_name" {
  description = "Name tag for this VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for this VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet inside this VPC"
  type        = string
}

variable "availability_zone" {
  description = "AZ to place the public subnet in"
  type        = string
  default     = "ap-south-1a"
}