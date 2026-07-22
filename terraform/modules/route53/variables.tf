variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "hosted_zone_id" {
  description = "Existing Route53 Hosted Zone ID"
  type        = string
}

variable "record_name" {
  description = "DNS Record Name"
  type        = string
}

variable "primary_alb_dns_name" {
  description = "Primary ALB DNS Name"
  type        = string
}

variable "primary_alb_zone_id" {
  description = "Primary ALB Hosted Zone ID"
  type        = string
}

variable "secondary_alb_dns_name" {
  description = "Secondary ALB DNS Name"
  type        = string
}

variable "secondary_alb_zone_id" {
  description = "Secondary ALB Hosted Zone ID"
  type        = string
}