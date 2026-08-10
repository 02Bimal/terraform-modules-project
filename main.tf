module "vpc" {
  source = "./modules/vpc"

  cidr_block        = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone
}

module "ec2" {
  source = "./modules/ec2-instances"

  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id
  instance_name = var.instance_name
}

module "s3" {
  source = "./modules/s3-bucket"

  bucket_name = var.bucket_name
}
