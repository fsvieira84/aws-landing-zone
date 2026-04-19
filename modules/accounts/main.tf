# Módulo base para provisionar contas adicionais e recursos de account vending.
# Este módulo é implementado como referência e pode ser expandido conforme o modelo da empresa.

resource "null_resource" "accounts_placeholder" {
  triggers = {
    created_at = timestamp()
  }
}
