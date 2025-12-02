variable "key_name" {
    type = string
  
}

variable "bastion_ami_id" {
    type = string
  
}
variable "security_group_ids" {
    type = list(string)
  
}
variable "subnet_id" {
    type = string
  
}
