variable "organization_name" {
  description = "Nome da organização."
  type        = string
}

variable "organizational_units" {
  description = "OUs a criar na organização."
  type = list(object({
    name        = string
    description = string
  }))
}

variable "accounts" {
  description = "Contas AWS a serem criadas."
  type = list(object({
    name        = string
    email       = string
    ou          = string
    description = string
  }))
}
