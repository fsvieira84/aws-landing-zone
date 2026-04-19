output "log_bucket_arn" {
  description = "ARN do bucket de logs."
  value       = aws_s3_bucket.log_bucket.arn
}

output "cloudtrail_arn" {
  description = "ARN do CloudTrail configurado."
  value       = aws_cloudtrail.main.arn
}
