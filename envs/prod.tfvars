project        = "myapp"
environment    = "prod"
aws_region     = "us-east-1"
aws_profile    = "prod"

vpc_cidr             = "10.30.0.0/16"
azs                  = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.30.1.0/24", "10.30.2.0/24"]
private_subnet_cidrs = ["10.30.11.0/24", "10.30.12.0/24"]
enable_nat           = true

ami_id           = "ami-0c101f26f147fa7fd"
instance_type    = "t3.medium"
key_name         = "prod-key"
ec2_user_data    = ""

desired_capacity  = 3
min_size          = 3
max_size          = 6

bucket_name          = "myapp-prod-artifacts-123456"
bucket_force_destroy = false

alb_enable_https    = true
alb_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"
alb_target_port     = 80
