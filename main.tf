module "organizations" {
  source = "./modules/organizations"

  organization_name = var.organization_name
  organizational_units = var.organizational_units
  accounts = var.accounts
}

module "network" {
  source = "./modules/network"

  aws_region   = var.aws_region
  vpcs         = var.vpcs
  common_tags  = {
    ManagedBy = "landing-zone-iac"
    Environment = "core"
  }
}

module "logging" {
  source = "./modules/logging"

  aws_region      = var.aws_region
  log_bucket_name = "${var.organization_name}-landing-zone-logs"
  common_tags     = {
    ManagedBy = "landing-zone-iac"
    Environment = "core"
  }
}

module "security" {
  source = "./modules/security"

  aws_region   = var.aws_region
  common_tags  = {
    ManagedBy = "landing-zone-iac"
    Environment = "core"
  }
}
