# --- VPC ---
module "vpc" {
  source               = "./modules/vpc"
  project              = var.project
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat           = var.enable_nat
}

# --- S3 bucket ---
module "s3" {
  source        = "./modules/s3"
  project       = var.project
  environment   = var.environment
  bucket_name   = var.bucket_name
  force_destroy = var.bucket_force_destroy
}

# --- ALB (public) ---
module "alb" {
  source            = "./modules/alb"
  project           = var.project
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  target_port     = var.alb_target_port
  enable_https    = var.alb_enable_https
  certificate_arn = var.alb_certificate_arn
}

# --- EC2 Auto Scaling Group behind ALB ---
module "ec2_asg" {
  source               = "./modules/ec2_asg"
  project              = var.project
  environment          = var.environment

  vpc_id               = module.vpc.vpc_id
  private_subnet_ids   = module.vpc.private_subnet_ids
  alb_sg_id            = module.alb.sg_id
  tg_arn               = module.alb.tg_arn

  ami_id               = var.ami_id
  instance_type        = var.instance_type
  key_name             = var.key_name
  user_data            = var.ec2_user_data
  app_port             = var.alb_target_port

  desired_capacity     = var.desired_capacity
  min_size             = var.min_size
  max_size             = var.max_size
}
