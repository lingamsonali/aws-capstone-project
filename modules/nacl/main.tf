########public-subnet##############
resource "aws_network_acl" "public" {
  vpc_id = var.vpc_id


  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 22
    to_port    = 22

  }
  ingress {
    protocol   = "tcp"
    rule_no    = 102
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80

  }
    ingress {
    protocol   = "tcp"
    rule_no    = 104
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443

  }
  ingress {
    protocol   = "tcp"
    rule_no    = 105
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535

  }

   
    egress {
    protocol   = "tcp"
    rule_no    = 200
    action     = "allow"
    cidr_block = var.private_cidr[0]
    from_port  = 22
    to_port    = 22
  }
   egress {
    protocol   = "tcp"
    rule_no    = 205
    action     = "allow"
    cidr_block = var.private_cidr[1]
    from_port  = 22
    to_port    = 22
  }
  egress {
    protocol   = "tcp"
    rule_no    = 210
    action     = "allow"
    cidr_block = var.vpc_cidr
    from_port  = 1024
    to_port    = 65535
  }
   egress {
    protocol   = "-1"
    rule_no    = 300
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }
  egress {
  rule_no    = 305
  protocol   = "tcp"
  action     = "allow"
  from_port  = 1024
  to_port    = 65535
  cidr_block = "0.0.0.0/0"
}




  tags = {
    Name = "public-subnet"
  }
}
########private-subnet##############
resource "aws_network_acl" "private" {
  vpc_id = var.vpc_id

    ingress {
    protocol   = "tcp"
    rule_no    = 145
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }


  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = var.public_cidr[0]
    from_port  = 22
    to_port    = 22
  }
  ingress {
    protocol   = "tcp"
    rule_no    = 102
    action     = "allow"
    cidr_block = var.public_cidr[1]
    from_port  = 22
    to_port    = 22
  }
  

  # HTTP 8080 from public subnets (ALB or Bastion)
  ingress {
    protocol   = "tcp"
    rule_no    = 110
    action     = "allow"
    cidr_block = var.public_cidr[0]
    from_port  = 8080
    to_port    = 8080
  }
  ingress {
    protocol   = "tcp"
    rule_no    = 115
    action     = "allow"
    cidr_block = var.public_cidr[1]
    from_port  = 8080
    to_port    = 8080
  }

  

  # RDS (MySQL 3306) internal communication
  ingress {
    protocol   = "tcp"
    rule_no    = 120
    action     = "allow"
    cidr_block = var.private_cidr[0]
    from_port  = 3306
    to_port    = 3306
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 121
    action     = "allow"
    cidr_block = var.private_cidr[1]
    from_port  = 3306
    to_port    = 3306
  }

  # EFS (2049)
  ingress {
    protocol   = "tcp"
    rule_no    = 130
    action     = "allow"
    cidr_block = var.private_cidr[0]
    from_port  = 2049
    to_port    = 2049
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 135
    action     = "allow"
    cidr_block = var.private_cidr[1]
    from_port  = 2049
    to_port    = 2049
  }
  ingress {
    protocol   = "tcp"
    rule_no    = 140
    action     = "allow"
    cidr_block = var.vpc_cidr
    from_port  = 1024
    to_port    = 65535
  }

  # Egress (allow internet via NAT)
  egress {
    protocol   = "-1"
    rule_no    = 200
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name = "private-nacl"
  }
}
#public_subnets  = module.vpc.public_subnet_id
#private_subnets = module.vpc.private_subnet_id


resource "aws_network_acl_association" "public_assoc" {
  count = length(var.public_subnet_ids)
  network_acl_id = aws_network_acl.public.id
  subnet_id = var.public_subnet_ids[count.index]
}

resource "aws_network_acl_association" "private_assoc" {
    count = length(var.private_subnet_ids)
    network_acl_id = aws_network_acl.private.id
    subnet_id = var.private_subnet_ids[count.index]
}

