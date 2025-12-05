##########################################
# VPC Module
##########################################
module "vpc" {
  source                = "./modules/vpc"
  cidr_block             = var.vpc_cidr
  vpc_name              = var.vpc_name
  public_subnet_cidr    = var.public_subnet_cidr
  private_subnet_cidr   = var.private_subnet_cidr
  azs                   = var.azs
}

##########################################
# Security Groups Module
##########################################
module "sg" {
  source = "./modules/security_groups"
  vpc_id = module.vpc.vpc_id
}

##########################################
# NACL Module
##########################################
module "nacl" {
  source          = "./modules/nacl"
  vpc_id          = module.vpc.vpc_id
  public_cidr = module.vpc.public_subnet_cidr
  private_cidr = module.vpc.private_subnet_cidr
  public_subnet_ids = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
}

#########################
#EFS
####################
module "efs" {
  source             = "./modules/efs"
  private_subnets    = module.vpc.private_subnet_ids
  efs_security_group = module.sg.efs_sg
  efs_name           = "project-efs"
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  alb_name          = var.alb_name
  public_subnet_ids = module.vpc.public_subnet_id
  lb_sg_ids         = [module.sg.alb_sg_id]
  tg_name           = var.tg_name
  target_port       = var.target_port

}
module "iam_roles" {
    source = "./modules/iam_roles"
  
}

module "asg" {
  source            = "./modules/asg"
  lt_name           = "my-launch-template"
  ami_id            = var.ami_id
  instance_type     = "t3.micro"
  key_name          = "my-key" 
  security_group_ids = [module.sg.auto_scaling_sg]
  instance_profile_name = module.iam_roles.ec2_instance_profile
  asg_name          = "my-asg"
  min_size          = 2
  max_size          = 4
  desired_capacity  = 2
  private_subnets   = module.vpc.private_subnet_ids
  target_group_arns = [module.alb.target_group_arn]
  efs_dns_name =   module.efs.dns_name

}

module "bastion_host" {
    source = "./modules/bastion_host"
    bastion_ami_id = "ami-0fa3fe0fa7920f68e"
    subnet_id = module.vpc.public_subnet_ids[0]
    key_name = "my-key"
    security_group_ids =   [module.sg.bastion_host_sg]
    
}
module "rds" {
  source = "./modules/rds"
  primary_identifier = "my-rds"
  primary_engine = "mysql"
  primary_engineversion = "8.0.39"
  primary_intance_class = "db.t3.micro"
  primary_subnet_ids = module.vpc.private_subnet_ids
  rds_sg_ids = [module.sg.rds_sg]
  db_name = "mydb"
  db_username = "admin"
  db_password = "my-db12345"


}
    
