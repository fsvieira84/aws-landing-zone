output "password_policy_id" {
  description = "ID da política de senha aplicada na conta."
  value       = aws_iam_account_password_policy.strict.id
}
