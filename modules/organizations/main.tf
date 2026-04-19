resource "aws_organizations_organization" "main" {
  aws_service_access_principals = [
    "cloudtrail.amazonaws.com",
    "config.amazonaws.com"
  ]
  feature_set = "ALL"
}

resource "aws_organizations_organizational_unit" "ou" {
  for_each = { for ou in var.organizational_units : ou.name => ou }

  name      = each.value.name
  parent_id = aws_organizations_organization.main.roots[0].id
}

resource "aws_organizations_account" "accounts" {
  for_each = { for account in var.accounts : account.name => account }

  name      = each.value.name
  email     = each.value.email
  parent_id = aws_organizations_organizational_unit.ou[each.value.ou].id
  role_name = "OrganizationAccountAccessRole"
}
