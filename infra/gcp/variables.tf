variable "project_id" {
  description = "GCP project ID used for the IaC example."
  type        = string
  default     = "demo-gcp-project"
}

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

variable "region" {
  description = "GCP region used for regional resources."
  type        = string
  default     = "us-central1"
}

variable "bucket_location" {
  description = "GCS bucket location."
  type        = string
  default     = "US"
}