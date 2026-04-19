variable "aws_region" {
  description = "AWS region for logging resources."
  type        = string
}

variable "log_bucket_name" {
  description = "Bucket name for centralized logs."
  type        = string
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {
    ManagedBy = "landing-zone-iac"
  }
}
