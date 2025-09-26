project        = "myapp"
environment    = "test"
aws_region     = "us-east-1"
aws_profile    = "default"

vpc_cidr             = "10.20.0.0/16"
azs                  = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.20.1.0/24", "10.20.2.0/24"]
private_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]
enable_nat           = true

ami_id           = "ami-0c101f26f147fa7fd"
instance_type    = "t3.small"
key_name         = "team-key"
ec2_user_data    = ""

desired_capacity  = 2
min_size          = 2
max_size          = 4

bucket_name          = "myapp-test-artifacts-123456"
bucket_force_destroy = false

alb_enable_https    = true
alb_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
alb_target_port     = 80
