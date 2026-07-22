output "db_instance_endpoint" {
  value = aws_db_instance.this.endpoint
}

output "db_instance_identifier" {
  value = aws_db_instance.this.identifier
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.this.name
}