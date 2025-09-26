variable "project"            { type = string }
variable "environment"        { type = string }

variable "vpc_id"             { type = string }
variable "private_subnet_ids" { type = list(string) }

variable "ami_id"             { type = string }
variable "instance_type"      { type = string }
variable "key_name"           { type = string  default = null }
variable "user_data"          { type = string  default = "" }

variable "alb_sg_id"          { type = string }
variable "app_port"           { type = number }

variable "tg_arn"             { type = string }

variable "desired_capacity"   { type = number }
variable "min_size"           { type = number }
variable "max_size"           { type = number }
