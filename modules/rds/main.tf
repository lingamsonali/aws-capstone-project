resource "aws_db_subnet_group" "rds_subnet_group" {
    name = "${var.primary_identifier}-subnetgroup"
    subnet_ids = [var.primary_subnet_ids]
    tags = {
        Name = "${var.primary_identifier}-subnet-group"
    }
  
}



resource "aws_db_instance" "primary_db" {
    identifier = var.primary_identifier
    engine = var.primary_engine
    engine_version = var.primary_engineversion
    instance_class = var.primary_intanceclass

    allocated_storage = 20
    storage_type            = "gp3"
    db_subnet_group_name    = aws_db_subnet_group.rds_subnet_group.arn
    vpc_security_group_ids  = var.rds_sg_ids
    

    multi_az                = true              # Enables standby instance
    publicly_accessible     = false             # MUST be private subnet

    username                = var.db_username
    password                = var.db_password
    db_name                 = var.db_name
     skip_final_snapshot     = true

    tags = {
        Name = "primary-db"
    }
    }
  
resource "aws_db_instance" "read-replica" {
    identifier = "${var.primary_identifier}-my-read-replica"
    replicate_source_db = aws_db_instance.primary_db.identifier
    instance_class = aws_db_instance.primary_db.instance_class
    db_subnet_group_name            = aws_db_subnet_group.db_subnet.name
    vpc_security_group_ids          = var.rds_sg_ids

    tags = {
        Name = "read-replica"
    }
}
  

