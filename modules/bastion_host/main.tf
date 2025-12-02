resource "aws_instance" "bastion_host" {
    ami = var.bastion_ami_id
    instance_type = "t2.micro"
    subnet_id = var.subnet_id
    key_name = var.key_name
    vpc_security_group_ids = var.security_group_ids
  tags = {
    Name = "bastion-host"
  }
}

