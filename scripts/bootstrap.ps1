param(
  [string]$Profile = "default",
  [string]$Region  = "us-east-1"
)

Write-Host "Bootstrap de Terraform para AWS Landing Zone"
Write-Host "Profile: $Profile" -ForegroundColor Cyan
Write-Host "Region:  $Region" -ForegroundColor Cyan

$env:AWS_PROFILE = $Profile

terraform init
if ($LASTEXITCODE -ne 0) { throw "terraform init failed" }

terraform fmt -check
if ($LASTEXITCODE -ne 0) { throw "terraform fmt failed" }

terraform validate
if ($LASTEXITCODE -ne 0) { throw "terraform validate failed" }

terraform plan -var="aws_profile=$Profile" -var="aws_region=$Region"
