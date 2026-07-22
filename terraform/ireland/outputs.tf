output "vpc_id" {
  value = module.vpc.vpc_id
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "rds_endpoint" {
  value = module.rds.db_instance_endpoint
}

output "bucket_name" {
  value = module.s3.bucket_name
}

output "autoscaling_group" {
  value = module.ec2.autoscaling_group_name
}