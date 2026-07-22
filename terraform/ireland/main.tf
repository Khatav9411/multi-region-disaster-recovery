data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}



module "vpc" {

  source = "../modules/vpc"

  project_name = var.project_name
  environment  = var.environment

  vpc_cidr = var.vpc_cidr

  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr

  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  availability_zone_1 = var.availability_zone_1
  availability_zone_2 = var.availability_zone_2
}

module "security" {

  source = "../modules/security"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.vpc.vpc_id

  allowed_ssh_ip = var.allowed_ssh_ip
}

module "alb" {

  source = "../modules/alb"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = [
    module.vpc.public_subnet_1_id,
    module.vpc.public_subnet_2_id
  ]

  alb_security_group_id = module.security.alb_security_group_id
}

module "ec2" {

  source = "../modules/ec2"

  project_name = var.project_name
  environment  = var.environment

  ami_id = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  private_subnet_ids = [
    module.vpc.private_subnet_1_id,
    module.vpc.private_subnet_2_id
  ]

  ec2_security_group_id = module.security.ec2_security_group_id

  target_group_arn = module.alb.target_group_arn
}

module "rds" {

  source = "../modules/rds"

  project_name = var.project_name
  environment  = var.environment

  private_subnet_ids = [
    module.vpc.private_subnet_1_id,
    module.vpc.private_subnet_2_id
  ]

  rds_security_group_id = module.security.rds_security_group_id

  db_password = var.db_password
}

module "s3" {

  source = "../modules/s3"

  project_name = var.project_name
  environment  = var.environment

  bucket_name = var.bucket_name
}

module "monitoring" {

  source = "../modules/monitoring"

  project_name = var.project_name

  environment = var.environment

  alarm_email = var.alarm_email

  alb_arn_suffix = module.alb.alb_arn_suffix

  target_group_arn_suffix = module.alb.target_group_arn_suffix
}