module "vpc_a" {
  source              = "./modules/vpc"
  vpc_name            = "vpc-a"
  vpc_cidr            = var.vpc_a_cidr
  public_subnet_cidr  = "10.0.1.0/24"
  availability_zone   = "ap-south-1a"
}

module "vpc_b" {
  source              = "./modules/vpc"
  vpc_name            = "vpc-b"
  vpc_cidr            = var.vpc_b_cidr
  public_subnet_cidr  = "10.1.1.0/24"
  availability_zone   = "ap-south-1a"
}

module "vpc_c" {
  source              = "./modules/vpc"
  vpc_name            = "vpc-c"
  vpc_cidr            = var.vpc_c_cidr
  public_subnet_cidr  = "10.2.1.0/24"
  availability_zone   = "ap-south-1a"
}

module "peering_a_b" {
  source = "./modules/peering"

  peering_name              = "vpc-a-to-vpc-b"
  requester_vpc_id          = module.vpc_a.vpc_id
  requester_cidr            = module.vpc_a.vpc_cidr
  requester_route_table_id  = module.vpc_a.public_route_table_id
  accepter_vpc_id           = module.vpc_b.vpc_id
  accepter_cidr             = module.vpc_b.vpc_cidr
  accepter_route_table_id   = module.vpc_b.public_route_table_id
}

module "peering_b_c" {
  source = "./modules/peering"

  peering_name              = "vpc-b-to-vpc-c"
  requester_vpc_id          = module.vpc_b.vpc_id
  requester_cidr            = module.vpc_b.vpc_cidr
  requester_route_table_id  = module.vpc_b.public_route_table_id
  accepter_vpc_id           = module.vpc_c.vpc_id
  accepter_cidr             = module.vpc_c.vpc_cidr
  accepter_route_table_id   = module.vpc_c.public_route_table_id
}

module "ec2_a" {
  source = "./modules/ec2"

  instance_name       = "ec2-vpc-a"
  vpc_id              = module.vpc_a.vpc_id
  subnet_id           = module.vpc_a.public_subnet_id
  key_pair_name       = var.key_pair_name
  allowed_cidr_blocks = [var.my_ip, var.vpc_b_cidr]
}

module "ec2_b" {
  source = "./modules/ec2"

  instance_name       = "ec2-vpc-b"
  vpc_id              = module.vpc_b.vpc_id
  subnet_id           = module.vpc_b.public_subnet_id
  key_pair_name       = var.key_pair_name
  allowed_cidr_blocks = [var.my_ip, var.vpc_a_cidr, var.vpc_c_cidr]
}

module "ec2_c" {
  source = "./modules/ec2"

  instance_name       = "ec2-vpc-c"
  vpc_id              = module.vpc_c.vpc_id
  subnet_id           = module.vpc_c.public_subnet_id
  key_pair_name       = var.key_pair_name
  allowed_cidr_blocks = [var.my_ip, var.vpc_b_cidr]
}