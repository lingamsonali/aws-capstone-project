output "vpc_id" {
  value = aws_vpc.my_vpc.id
}
output "vpc_cidr" {
    value = aws_vpc.my_vpc.cidr_block
  
}

output "public_subnet_id" {
  value = [for s in aws_subnet.public_subnet : s.id]
}

output "private_subnet_id" {
  value =  [for s in aws_subnet.private_subnet : s.id]
}

output "public_subnet_ids" {
  value = [for s in aws_subnet.public_subnet : s.id]
}

output "private_subnet_ids" {
  value = [for s in aws_subnet.private_subnet : s.id]
}

output "public_subnet_cidr" {
  value = [for s in aws_subnet.public_subnet : s.cidr_block]
}

output "private_subnet_cidr" {
  value = [for s in aws_subnet.private_subnet : s.cidr_block]
}
