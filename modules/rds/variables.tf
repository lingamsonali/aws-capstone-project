variable "primary_identifier" {
    type = string
  
}
variable "primary_engine" {
    type = string
  
}
variable "primary_engineversion" {
    type = string
  
}
variable "primary_intance_class" {
    type = string
  
}
variable "primary_subnet_ids" {
    type = list(string)  
}
variable "db_username" {
    type = string
}
variable "db_password" {
    type = string
  
}
variable "db_name" {
    type = string
  
}
variable "rds_sg_ids" {
    type = list(string)
  
}


