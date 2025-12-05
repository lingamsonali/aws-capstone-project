resource "aws_vpc" "my_vpc" {
    cidr_block       = var.cidr_block
    instance_tenancy = "default"
    enable_dns_support = true 
    enable_dns_hostnames = true 

    tags = {
        Name = var.vpc_name
  }
}
#####public_subnet####
resource "aws_subnet" "public_subnet" {

    count = length(var.public_subnet_cidr)
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.public_subnet_cidr[count.index]
    map_public_ip_on_launch = true
    availability_zone = var.azs[count.index]
    tags = {
        Name = "${var.vpc_name}-publicsubnet-${count.index}"
    }
  
}
resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.my_vpc.id
    tags = {
        Name = "${var.vpc_name}-main_igw"
    }
  
}

resource "aws_route_table" "public_routetable"{
    vpc_id = aws_vpc.my_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }
    tags = {
      Name = "public_rt"
    }
}

resource "aws_route_table_association" "public_route_association" {
    count = length(aws_subnet.public_subnet)
    subnet_id = aws_subnet.public_subnet[count.index].id
    route_table_id = aws_route_table.public_routetable.id
  
}
#####private subnet###
resource "aws_subnet" "private_subnet" {
    count = length(var.private_subnet_cidr)
    vpc_id = aws_vpc.my_vpc.id 
    cidr_block = var.private_subnet_cidr[count.index]
    availability_zone = var.azs[count.index]
    tags = {
      Name = "${var.vpc_name}-private_subnet-${count.index}"
    }

  
}
resource "aws_eip" "my_ip" {
    count = length(aws_subnet.public_subnet)
    domain = "vpc"
    depends_on = [ aws_internet_gateway.my_igw ]

  
}


resource "aws_nat_gateway" "nat" {
    count = length(aws_subnet.public_subnet)
    subnet_id = aws_subnet.public_subnet[count.index].id 
    allocation_id = aws_eip.my_ip[count.index].id 
    depends_on = [aws_internet_gateway.my_igw]
    

  
}

resource "aws_route_table" "private_rt" {
    vpc_id = aws_vpc.my_vpc.id 
    count = length(aws_subnet.private_subnet)
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat[count.index].id 
    }
    tags = {
      Name =  "${var.vpc_name}-private-rt-${count.index}"
    }
  
}
resource "aws_route_table_association" "private_rt_assoc" {
    count = length(aws_subnet.private_subnet)
    subnet_id = aws_subnet.private_subnet[count.index].id 
    route_table_id = aws_route_table.private_rt[count.index].id  
}
