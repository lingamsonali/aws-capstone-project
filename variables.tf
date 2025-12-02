##############################
# VPC Variables
##############################
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "my_vpc"
}

variable "public_subnet_cidr" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24","10.0.3.0/24"]
}

variable "private_subnet_cidr" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.2.0/24","10.0.4.0/24"]
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-east-1a","us-east-1b"]
}
##############################
# ALB Variables
##############################
variable "alb_name" {
  description = "Name of the Application Load Balancer"
  type        = string
  default     = "my-alb"
}

variable "tg_name" {
  description = "Name of the target group for ALB"
  type        = string
  default     = "my-tg"
}

variable "target_port" {
  description = "Port for target group"
  type        = number
  default     = 8080
}
##############################
# Auto Scaling Group Variables
##############################


variable "ami_id" {
  description = "AMI ID for instances"
  type        = string
  default     = "ami-0fa3fe0fa7920f68e"
}
