provider "aws" {
  region = var.aws_region

}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name

}

module "igw" {
  source   = "./modules/internet_gateway"
  igw_name = var.igw_name
  vpc_id   = module.vpc.vpc_id
}

module "subnet" {
  source            = "./modules/subnet"
  subnet_cidr       = var.subnet_cidr
  subnet_name       = var.subnet_name
  vpc_id            = module.vpc.vpc_id
  availability_zone = var.aws_az
}

module "route_table" {
  source           = "./modules/route_table"
  route_table_name = var.route_table_name
  vpc_id           = module.vpc.vpc_id
  igw_id           = module.igw.igw_id
  subnet_id        = module.subnet.subnet_id

}

module "security_group" {
  source                     = "./modules/security_group"
  security_group_name        = var.security_group_name
  vpc_id                     = module.vpc.vpc_id
  security_group_description = var.security_group_description
}

module "ec2" {
  source                 = "./modules/ec2"
  ami_id                 = var.ec2_ami_id
  instance_type          = var.ec2_instance_type
  subnet_id              = module.subnet.subnet_id
  vpc_security_group_ids = [module.security_group.security_group_id]
  key_name               = var.ec2_key_name
  instance_name          = var.ec2_instance_name

}