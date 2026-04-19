output "vpc_ids" {
  description = "IDs das VPCs criadas."
  value       = [for vpc in aws_vpc.vpc : vpc.id]
}

output "public_subnet_ids" {
  description = "IDs das sub-redes públicas."
  value       = [for subnet in aws_subnet.public : subnet.id]
}

output "private_subnet_ids" {
  description = "IDs das sub-redes privadas."
  value       = [for subnet in aws_subnet.private : subnet.id]
}
