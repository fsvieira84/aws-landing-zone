variable "aws_region" {
  description = "AWS region for security resources."
  type        = string
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {
    ManagedBy = "landing-zone-iac"
  }
}
