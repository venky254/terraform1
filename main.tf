
 module "vpc" {
  source            = "./modules/vpc"
  vpc_cidr_block    = var.vpc_cidr_block
  instance_tenancy  = var.instance_tenancy
  vpc_name          = var.vpc_name
}

module "subnets" {
  source         = "./modules/subnets"
  vpc_id         = module.vpc.vpc_id
  pub_cidr_block = var.pub_cidr_block
  pvt_cidr_block = var.pvt_cidr_block
  pub_sub_Name   = var.pub_sub_Name
  pvt_sub_Name   = var.pvt_sub_Name
}

module "igw" {
  source = "./modules/igw"
  vpc_id = module.vpc.vpc_id
  aws_internet_gateway_name = var.aws_internet_gateway_name
}

module "eip" {
  source = "./modules/eip"
  venkat_eip_name = var.venkat_eip_name
}

module "nat" {
  source           = "./modules/nat"
  public_subnet_id = module.subnets.public_subnet_id
  eip_ip_id = module.eip.eip_ip_id
  nat_name = var.nat_name
}

module "route-tables" {
  source                = "./modules/routetable"
  vpc_id                = module.vpc.vpc_id
  igw_id                = module.igw.igw_id
  nat_id                = module.nat.nat_id
  public_subnet_id      = module.subnets.public_subnet_id
  private_subnet_id     = module.subnets.private_subnet_id
  public_rt_cidr_block  = var.public_rt_cidr_block
  private_rt_cidr_block = var.private_rt_cidr_block
  pub_route_table_name  = var.pub_rout_table_name
  pvt_route_table_name  = var.pvt_rout_table_name
}

module "sg" {
  source = "./modules/sg"
  sg_name = var.sg_name
  vpc_id  = module.vpc.vpc_id
}

module "key-pair" {
  source = "./modules/key-pair"
  venkat_key_pair_name = var.venkat_key_pair_name
  public_key = var.public_key
}




module "ec2" {
  source = "./modules/Ec2"
  ami                    = var.ami
  instance_type               = var.instance_type
  pub_association =  var.pub_association
  pub_ec2_name                    = var.pub_ec2_name
  public_subnet_id = module.subnets.public_subnet_id
  pvt_association = var.pvt_association
  pvt_ec2_name                    = var.pvt_ec2_name
  pvt_sub_id     = module.subnets.private_subnet_id
  sg_id = module.sg.sg_id
  keypair-name = module.key-pair.keypair-name
}









