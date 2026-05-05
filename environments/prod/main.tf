module "vpc" {
  source = "../../modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

module "security_group" {
  source = "../../modules/security-group"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id

  # Prod: restrict SSH to your office/VPN IP — never open to 0.0.0.0/0
  ssh_allowed_cidrs = var.ssh_allowed_cidrs
}

module "ec2" {
  source = "../../modules/ec2"

  project_name      = var.project_name
  environment       = var.environment
  instance_type     = var.instance_type
  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.security_group.security_group_id
  root_volume_size_gb = 30

  # Prod: prevent accidental termination from CLI or console
  enable_termination_protection = true
}

module "s3" {
  source = "../../modules/s3"

  project_name  = var.project_name
  environment   = var.environment
  bucket_suffix = "app"

  # Prod: never allow force-destroy — require manual bucket emptying first
  force_destroy = false
}
