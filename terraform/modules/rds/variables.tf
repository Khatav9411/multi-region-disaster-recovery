variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "rds_security_group_id" {
  description = "RDS Security Group"
  type        = string
}

variable "db_name" {
  default = "drdb"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  description = "Database Password"
  type        = string
  sensitive   = true
}

variable "instance_class" {
  default = "db.t3.micro"
}

# variable "allocated_storage" {
#   default = 20
# }

variable "engine_version" {
  default = "8.0"
}

variable "allocated_storage" {
  type    = number
  default = 20

  validation {
    condition     = var.allocated_storage >= 20
    error_message = "Allocated storage must be at least 20 GB."
  }
}