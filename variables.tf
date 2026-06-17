variable "aws_region" {
  description = "AWS region where all resources will be created"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_a_cidr" {
  description = "CIDR block for VPC-A"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_b_cidr" {
  description = "CIDR block for VPC-B"
  type        = string
  default     = "10.1.0.0/16"
}

variable "vpc_c_cidr" {
  description = "CIDR block for VPC-C"
  type        = string
  default     = "10.2.0.0/16"
}

variable "key_pair_name" {
  description = "Name of an existing AWS EC2 key pair for SSH access"
  type        = string
}

variable "my_ip" {
  description = "Your local public IP, in CIDR notation, for SSH access"
  type        = string
}