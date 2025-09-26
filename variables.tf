variable "project"      { type = string }
variable "environment"  { type = string }
variable "aws_region"   { type = string }
variable "aws_profile"  { type = string  default = null }

# VPC
variable "vpc_cidr"             { type = string }
variable "azs"                  { type = list(string) }
variable "public_subnet_cidrs"  { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "enable_nat"           { type = bool   default = true }

# S3
variable "bucket_name"          { type = string }
variable "bucket_force_destroy" { type = bool default = false }

# ALB
variable "alb_enable_https"     { type = bool   default = false }
variable "alb_certificate_arn"  { type = string default = null }
variable "alb_target_port"      { type = number default = 80 }

# EC2 ASG
variable "ami_id"               { type = string }
variable "instance_type"        { type = string }
variable "key_name"             { type = string default = null }
variable "ec2_user_data"        { type = string default = "" }
variable "desired_capacity"     { type = number default = 1 }
variable "min_size"             { type = number default = 1 }
variable "max_size"             { type = number default = 2 }
