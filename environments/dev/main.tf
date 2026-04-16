module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr      = var.vpc_cidr
  public_subnet = var.public_subnet
}

module "ec2" {
  source = "../../modules/ec2"

  subnet_id     = module.vpc.subnet_id
  vpc_id        = module.vpc.vpc_id
  ami           = var.ami
  instance_type = var.instance_type
}

module "s3" {
  source = "../../modules/s3"

  bucket_name = var.bucket_name
}
