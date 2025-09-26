output "vpc_id"             { value = module.vpc.vpc_id }
output "public_subnet_ids"  { value = module.vpc.public_subnet_ids }
output "private_subnet_ids" { value = module.vpc.private_subnet_ids }

output "alb_dns_name"       { value = module.alb.alb_dns_name }
output "alb_sg_id"          { value = module.alb.sg_id }
output "alb_tg_arn"         { value = module.alb.tg_arn }

output "asg_name"           { value = module.ec2_asg.asg_name }
output "lt_id"              { value = module.ec2_asg.launch_template_id }
output "instance_sg_id"     { value = module.ec2_asg.sg_id }

output "s3_bucket_name"     { value = module.s3.bucket_name }
