output "ec2_instance_profile" {
  value = aws_iam_instance_profile.ec2_app_profile.name
}
output "ec2_app_role" {
  value = aws_iam_role.ec2_app_role.name
}
