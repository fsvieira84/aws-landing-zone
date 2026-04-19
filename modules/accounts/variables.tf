variable "accounts" {
  description = "Lista de contas adicionais a provisionar."
  type = list(object({
    name        = string
    email       = string
    ou          = string
    description = string
  }))
  default = []
}
