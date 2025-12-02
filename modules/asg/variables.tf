variable "lt_name" { type = string }
variable "ami_id" { type = string }
variable "instance_type" { type = string }
variable "key_name" { type = string }
variable "instance_profile_name" { type = string }
variable "security_group_ids" { type = list(string) }
variable "efs_dns_name" { type = string}
variable "asg_name" { type = string }
variable "min_size" { type = number }
variable "max_size" { type = number }
variable "desired_capacity" { type = number }
variable "private_subnets" { type = list(string) }
variable "target_group_arns" { type = list(string) }
variable "tomcat_version" {
    type = string
    default = "9.0.88"
  
}
