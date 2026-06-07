variable "region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name."
  type        = string
}

variable "kms_key_id" {
  description = "Optional KMS key ARN/ID for SSE-KMS. Leave null for SSE-S3 (AES256)."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to the bucket."
  type        = map(string)
  default = {
    Project   = "terraform-examples"
    ManagedBy = "Terraform"
  }
}
