resource "aws_db_subnet_group" "this" {

  name = "${var.project_name}-${var.environment}-subnet-group"

  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.project_name}-${var.environment}-subnet-group"
  }

}

resource "aws_db_parameter_group" "this" {

  name = "${var.project_name}-${var.environment}-parameter-group"

  family = "mysql8.0"

  description = "Parameter Group"

}

resource "aws_db_instance" "this" {

  identifier = "${var.project_name}-${var.environment}-mysql"

  engine = "mysql"

  engine_version = var.engine_version

  instance_class = var.instance_class

  allocated_storage = var.allocated_storage

  db_name = var.db_name

  username = var.db_username

  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.this.name

  vpc_security_group_ids = [
    var.rds_security_group_id
  ]

  parameter_group_name = aws_db_parameter_group.this.name

  publicly_accessible = false

  multi_az = true

  storage_encrypted = true

  skip_final_snapshot = true

  deletion_protection = false

  backup_retention_period = 7

  auto_minor_version_upgrade = true

  apply_immediately = true

  tags = {
    Name = "${var.project_name}-${var.environment}-mysql"
  }

}