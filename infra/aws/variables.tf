variable "project_name" {
  description = "Project name used for resource naming."
  type        = string
  default     = "multi-cloud-iac-security"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region used for the IaC example."
  type        = string
  default     = "us-east-1"
}

variable "aws_account_id" {
  description = "Demo AWS account ID used only for unique bucket naming."
  type        = string
  default     = "123456789012"
}

variable "aws_replica_region" {
  description = "AWS replica region used for S3 cross-region replication."
  type        = string
  default     = "us-west-2"
}