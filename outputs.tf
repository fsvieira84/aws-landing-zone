output "organization_id" {
  description = "ID da organização AWS criada ou existente."
  value       = module.organizations.organization_id
}

output "core_account_ids" {
  description = "IDs das contas de core criadas."
  value       = module.organizations.account_ids
}

output "default_vpc_ids" {
  description = "IDs das VPCs criadas no módulo de rede."
  value       = module.network.vpc_ids
}
