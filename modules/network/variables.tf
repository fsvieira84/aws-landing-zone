variable "aws_region" {
  description = "AWS region for network resources."
  type        = string
}

variable "vpcs" {
  description = "Lista de VPCs e sub-redes a criar."
  type = list(object({
    name                 = string
    cidr                 = string
    public_subnet_cidrs  = list(string)
    private_subnet_cidrs = list(string)
  }))
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {
    ManagedBy = "landing-zone-iac"
  }
}
