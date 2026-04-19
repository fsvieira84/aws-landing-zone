provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

provider "aws" {
  alias   = "management"
  region  = var.aws_region
  profile = var.aws_profile
}
