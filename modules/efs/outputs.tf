output "efs_id" {
value = aws_efs_file_system.my-efs.id 
}
output "dns_name" {
    value = aws_efs_file_system.my-efs.dns_name
  
}