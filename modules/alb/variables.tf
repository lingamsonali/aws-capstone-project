variable "alb_name" {
    type = string
  }

variable "vpc_id"{
    type = string
}  

variable "public_subnet_ids" {
    type = list(string)
  }
variable "lb_sg_ids" {
    type = list(string)
  }    
variable "tg_name" {
    type = string
  }  

variable "target_port" {
    type = string
  }
    