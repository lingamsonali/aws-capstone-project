resource "aws_launch_template" "my_template" {
    name = var.lt_name
    image_id = var.ami_id 
    instance_type = var.instance_type
    key_name = var.key_name
    iam_instance_profile {
      name = var.instance_profile_name
    }
    vpc_security_group_ids = var.security_group_ids
    
    user_data = base64encode(templatefile("${path.module}/userdata.tpl",
    {
        efs_dns_name = var.efs_dns_name,
        TOMCAT_VERSION = var.tomcat_version
    }
    ))

  
}




resource "aws_autoscaling_group" "my_asg" {
    name                     =  var.asg_name
    max_size                  = var.max_size
    min_size                  = var.min_size
    desired_capacity          = var.desired_capacity
    vpc_zone_identifier       = var.private_subnets
    health_check_type         = "EC2"
    target_group_arns = var.target_group_arns
    launch_template {
        id      = aws_launch_template.my_template.id 
        version = "$Latest"
  }
    

    
    
  
}

