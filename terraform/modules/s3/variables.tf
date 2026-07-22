variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

# variable "bucket_name" {
#   description = "Unique S3 Bucket Name"
#   type        = string
# }

variable "enable_versioning" {
  description = "Enable Bucket Versioning"
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Delete bucket even if not empty"
  type        = bool
  default     = false
}

variable "bucket_name" {
  type = string

  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 63
    error_message = "S3 bucket name must be between 3 and 63 characters."
  }
}