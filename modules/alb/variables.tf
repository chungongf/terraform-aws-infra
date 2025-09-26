variable "project"           { type = string }
variable "environment"       { type = string }
variable "vpc_id"            { type = string }
variable "public_subnet_ids" { type = list(string) }

variable "target_port"       { type = number }
variable "enable_https"      { type = bool }
variable "certificate_arn"{ 
    type = string 
    default = null
    }
