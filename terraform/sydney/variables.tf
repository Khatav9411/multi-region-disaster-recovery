variable "project_name" {
  default = "multi-region-dr"
}

# variable "environment" {
#   default = "dr"
# }

variable "aws_region" {
  default = "ap-southeast-2"
}

variable "vpc_cidr" {
  default = "10.1.0.0/16"
}

variable "public_subnet_1_cidr" {
  default = "10.1.1.0/24"
}

variable "public_subnet_2_cidr" {
  default = "10.1.2.0/24"
}

variable "private_subnet_1_cidr" {
  default = "10.1.11.0/24"
}

variable "private_subnet_2_cidr" {
  default = "10.1.12.0/24"
}

variable "availability_zone_1" {
  default = "ap-southeast-2a"
}

variable "availability_zone_2" {
  default = "ap-southeast-2b"
}

variable "allowed_ssh_ip" {
  default = "0.0.0.0/0"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI"
}

# variable "instance_type" {
#   default = "t3.micro"
# }

variable "db_password" {
  sensitive = true
}

variable "alarm_email" {}

variable "bucket_name" {}

variable "environment" {
  type    = string
  default = "dr"

  validation {
    condition     = contains(["primary", "dr"], var.environment)
    error_message = "Environment must be either 'primary' or 'dr'."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"

  validation {
    condition = contains(
      ["t3.micro", "t3.small", "t3.medium"],
      var.instance_type
    )
    error_message = "Allowed instance types: t3.micro, t3.small, t3.medium."
  }
}