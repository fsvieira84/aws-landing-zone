variable "aws_region" {
  description = "AWS region used for management and shared resources."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile name for the management account."
  type        = string
  default     = "default"
}

variable "organization_name" {
  description = "Nome da organização AWS."
  type        = string
  default     = "example-corp"
}

variable "accounts" {
  description = "Lista de contas iniciais a serem criadas dentro da organização."
  type = list(object({
    name        = string
    email       = string
    ou          = string
    description = string
  }))
  default = [
    {
      name        = "management"
      email       = "management@example.com"
      ou          = "Core"
      description = "Conta de gerenciamento e governança"
    },
    {
      name        = "log"
      email       = "log@example.com"
      ou          = "Core"
      description = "Conta de logs e auditoria"
    },
    {
      name        = "security"
      email       = "security@example.com"
      ou          = "Security"
      description = "Conta de segurança e conformidade"
    }
  ]
}

variable "organizational_units" {
  description = "Lista de unidades organizacionais iniciais."
  type = list(object({
    name        = string
    description = string
  }))
  default = [
    {
      name        = "Core"
      description = "Recursos centrais e contas de suporte"
    },
    {
      name        = "Security"
      description = "Contas dedicadas à segurança e auditoria"
    },
    {
      name        = "Sandbox"
      description = "Ambientes de experimentação e POCs"
    },
    {
      name        = "Production"
      description = "Contas de produção e ambientes críticos"
    }
  ]
}

variable "vpcs" {
  description = "Configuração básica de VPCs para cada ambiente."
  type = list(object({
    name      = string
    cidr      = string
    az_count  = number
    public_subnet_cidrs  = list(string)
    private_subnet_cidrs = list(string)
  }))
  default = [
    {
      name      = "shared-services"
      cidr      = "10.0.0.0/16"
      az_count  = 2
      public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
      private_subnet_cidrs = ["10.0.101.0/24", "10.0.102.0/24"]
    }
  ]
}
