variable "vpc_name" {
    type = string
    description = "name tag for vpc"
  
}
variable "cidr_block" {
    type = string
    description = "vpc cidr"
}

variable "public_subnet_cidr" {
    type =  list(string) 
}
variable "private_subnet_cidr" {
    type =  list(string)
  
}
variable "azs" {
    type = list(string)
}
