provider "aws" {
  region = var.region
}

module "network" {
  source = "./modules/network"

  vpc_cidr     = var.vpc_cidr
  subnet_cidr  = var.subnet_cidr
}

module "ec2" {
  source = "./modules/ec2"

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  subnet_id = module.network.subnet_id
  vpc_id    = module.network.vpc_id
}

terraform {
  backend "s3" {
    bucket         = "terraformmm"
    key            = "project/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
  }
}