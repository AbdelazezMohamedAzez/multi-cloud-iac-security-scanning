output "gcp_project_id" {
  description = "GCP project ID used by the Terraform example."
  value       = var.project_id
}

output "gcp_region" {
  description = "GCP region used by the Terraform example."
  value       = var.region
}

output "gcp_storage_bucket_name" {
  description = "Name of the secure GCS bucket."
  value       = google_storage_bucket.app_data.name
}

output "gcp_service_account_email" {
  description = "Email of the app runtime service account."
  value       = google_service_account.app_runtime.email
}

output "gcp_artifact_registry_repository" {
  description = "Name of the Artifact Registry repository."
  value       = google_artifact_registry_repository.app_images.repository_id
}