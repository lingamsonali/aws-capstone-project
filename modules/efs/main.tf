resource "aws_efs_file_system" "my-efs" {
    creation_token = "project-efs"
    encrypted = true
    tags = {
      Name = var.efs_name
    }
  
}

resource "aws_efs_mount_target" "private" {
    count = length(var.private_subnets)
    file_system_id = aws_efs_file_system.my-efs.id
    subnet_id = var.private_subnets[count.index]
    security_groups = [var.efs_security_group]
}
resource "aws_efs_access_point" "ec2" {
    file_system_id = aws_efs_file_system.my-efs.id
    posix_user {
    gid = 1000
    uid = 1000
  }
  root_directory {
    path = "/"
    creation_info {
      owner_gid   = 1000
      owner_uid   = 1000
      permissions = 0755
    }
  }
}
  
