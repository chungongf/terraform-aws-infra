output "alb_dns_name" { value = aws_lb.this.dns_name }
output "sg_id"        { value = aws_security_group.alb.id }
output "tg_arn"       { value = aws_lb_target_group.tg.arn }
