resource "aws_db_subnet_group" "rds_subnet_group" {
    name = "${var.primary_identifier}-subnetgroup"
    subnet_ids = var.primary_subnet_ids
    tags = {
        Name = "${var.primary_identifier}-subnet-group"
    }
  
}



resource "aws_db_instance" "primary_db" {
    identifier = var.primary_identifier
    engine = var.primary_engine
    engine_version = var.primary_engineversion
    instance_class = var.primary_intance_class

    allocated_storage = 20
    storage_type            = "gp3"
    db_subnet_group_name    = aws_db_subnet_group.rds_subnet_group.name
    vpc_security_group_ids  = var.rds_sg_ids
    

    multi_az                = true              
    publicly_accessible     = false             


    username                = var.db_username
    password                = var.db_password
    db_name                 = var.db_name
    skip_final_snapshot     = true
    backup_retention_period = 7
    backup_window = "02:00-03:00"
    

    tags = {
        Name = "primary-db"
    }
    }

resource "aws_db_snapshot" "manual_snapshot" {
    db_instance_identifier = aws_db_instance.primary_db.identifier
    db_snapshot_identifier = "${var.primary_identifier}-manual-snapshot"

  
}  
resource "aws_db_instance" "restored_db" {
    identifier = "${var.primary_identifier}-restored"
    snapshot_identifier = aws_db_snapshot.manual_snapshot.id
    instance_class = var.primary_intance_class
    db_subnet_group_name = aws_db_subnet_group.rds_subnet_group.name 
    vpc_security_group_ids = var.rds_sg_ids
  
}
  
resource "aws_db_instance" "read-replica" {
    identifier = "${var.primary_identifier}-my-read-replica"
    replicate_source_db = aws_db_instance.primary_db.arn
    instance_class = aws_db_instance.primary_db.instance_class

    db_subnet_group_name            = aws_db_subnet_group.rds_subnet_group.name

    vpc_security_group_ids          = var.rds_sg_ids

    depends_on = [ aws_db_instance.primary_db ]

    tags = {
        Name = "read-replica"
    }
}
  

