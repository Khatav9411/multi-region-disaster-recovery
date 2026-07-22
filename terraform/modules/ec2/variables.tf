variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "ami_id" {
  description = "Amazon Machine Image ID"
  type        = string
}

# variable "instance_type" {
#   description = "EC2 Instance Type"
#   type        = string
# }

variable "private_subnet_ids" {
  description = "Private Subnets"
  type        = list(string)
}

variable "ec2_security_group_id" {
  description = "EC2 Security Group"
  type        = string
}

variable "target_group_arn" {
  description = "ALB Target Group ARN"
  type        = string
}

variable "desired_capacity" {
  default = 2
}

variable "min_size" {
  default = 2
}

variable "max_size" {
  default = 4
}

variable "instance_type" {
  type = string

  validation {
    condition = contains(
      ["t3.micro", "t3.small", "t3.medium"],
      var.instance_type
    )
    error_message = "Unsupported EC2 instance type."
  }
}