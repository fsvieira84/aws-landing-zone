output "organization_id" {
  value = aws_organizations_organization.main.id
}

output "account_ids" {
  value = [for account in aws_organizations_account.accounts : account.id]
}
