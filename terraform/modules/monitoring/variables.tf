variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

# variable "instance_id" {
#   description = "EC2 Instance ID"
#   type        = string
# }

variable "alarm_email" {
  description = "Email address for SNS notifications"
  type        = string
}

variable "cpu_threshold" {
  description = "CPU utilization threshold"
  type        = number
  default     = 80
}

variable "alb_arn_suffix" {
  type = string
}

variable "target_group_arn_suffix" {
  type = string
}