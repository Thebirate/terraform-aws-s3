variable "project_name" {
  description = "The name of the project, used for resource naming."
  type        = string
}

variable "environment" {
  description = "The deployment environment (e.g., dev, prod)."
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket. If not provided, a name will be generated."
  type        = string
  default     = ""
}

variable "enable_versioning" {
  description = "Enable versioning for the S3 bucket."
  type        = bool
  default     = false
}

variable "kms_key_id" {
  description = "The ARN of the KMS key to use for encryption. If not provided, uses AES256 (SSE-S3) encryption."
  type        = string
  default     = null
}

variable "additional_tags" {
  description = "Additional tags to apply to the S3 bucket."
  type        = map(string)
  default     = {}
}
