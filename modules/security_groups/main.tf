resource "aws_security_group" "bastion_host_sg" {
    name = "bastion-sg"
    description = "allowing ssh to private subnet instance"
    vpc_id = var.vpc_id 
    

    ingress {
        description = "allowing ssh from ip"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "bastion-sg"
    }
}

resource "aws_security_group" "load_balancer_sg" {
    name = "load-balancer-sg"
    description = "public traffic on port 8080"
    vpc_id = var.vpc_id

    ingress {
        description = "public traffic on port 8080"
        from_port = 8080
        to_port = 8080
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "load balancer"
    }
}
resource "aws_security_group" "auto_scaling_sg" {
    name = "auto_scaling_sg"
    description = "auto scaling"
    vpc_id = var.vpc_id

    ingress {
        description = "allowing ssh from ip"
        from_port = 8080
        to_port = 8080
        protocol = "tcp"
        security_groups = [
             aws_security_group.load_balancer_sg.id ]
    }
    ingress  {
        description = "bastion host login"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        security_groups = [
             aws_security_group.bastion_host_sg.id ]

    }

    
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "asg-sg"
    }
}


resource "aws_security_group" "rds_sg" {
    name = "rds-sg"
    description = "My sql from private ASG instances"
    vpc_id = var.vpc_id

    ingress {
        description = "ASG instances"
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        security_groups = [ 
            aws_security_group.auto_scaling_sg.id
        ]
    }
    
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "rds-sg"
    }
}

resource "aws_security_group" "efs_sg" {
  name        = "efs-sg"
  description = "Allow NFS traffic (EFS)"
  vpc_id      = var.vpc_id

  ingress {
    description = "NFS"
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    security_groups = [
      aws_security_group.auto_scaling_sg.id
    ]
  }

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
