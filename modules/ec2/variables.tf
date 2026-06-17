variable "instance_name" {
  description = "Name tag for this EC2 instance"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID this instance's security group belongs to"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to launch the instance into"
  type        = string
}

variable "key_pair_name" {
  description = "Name of an existing AWS key pair for SSH access"
  type        = string
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to SSH and ping this instance"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}