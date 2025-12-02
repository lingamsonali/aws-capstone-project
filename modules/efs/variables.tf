variable "efs_name" {
    type = string
  
}
variable "private_subnets" {
    type = list(string)

  
}
variable "efs_security_group"{
    type = string
}