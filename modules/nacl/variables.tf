variable "vpc_id" {
  type = string
}


variable "public_cidr" {
  type = list(string)
}

variable "private_cidr" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
  
}