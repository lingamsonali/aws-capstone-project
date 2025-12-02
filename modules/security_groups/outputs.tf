output "alb_sg_id" {
  value = aws_security_group.load_balancer_sg.id
}

output "auto_scaling_sg" {
  value = aws_security_group.auto_scaling_sg.id
}

output "rds_sg" {
  value = aws_security_group.rds_sg.id
}

output "bastion_host_sg" {
  value = aws_security_group.bastion_host_sg.id
}
output "efs_sg" {
  value = aws_security_group.efs_sg.id
}
