output "target_group_arn" {
  value       = aws_lb_target_group.my_tg.arn
  description = "ARN of the ALB target group"
}
