module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  project_name    = var.project_name
}

module "security" {
  source        = "./modules/security"
  vpc_id        = module.vpc.vpc_id
  project_name  = var.project_name
}

module "ec2" {
  source             = "./modules/ec2"
  subnet_id          = module.vpc.private_subnet_ids[0]
  instance_type      = var.instance_type
  key_name           = var.key_name
  security_group_id  = module.security.ec2_sg
  user_data          = file("user_data.sh")
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnets    = module.vpc.public_subnet_ids
  alb_sg            = module.security.alb_sg
  instance_id       = module.ec2.instance_id
}
