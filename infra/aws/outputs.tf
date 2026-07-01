output "aws_region" {
  description = "AWS region used by the Terraform example."
  value       = var.aws_region
}

output "aws_app_data_bucket_name" {
  description = "Name of the secure application data S3 bucket."
  value       = aws_s3_bucket.app_data.id
}

output "aws_logs_bucket_name" {
  description = "Name of the S3 access logs bucket."
  value       = aws_s3_bucket.logs.id
}

output "aws_kms_key_id" {
  description = "KMS key used for S3 encryption."
  value       = aws_kms_key.iac_demo.key_id
}