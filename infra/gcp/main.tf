locals {
  name_prefix = "${var.project_name}-${var.environment}"

  labels = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
    purpose     = "iac-security-scanning"
  }
}

resource "google_kms_key_ring" "iac_demo" {
  name     = "${local.name_prefix}-keyring"
  location = var.region
}

resource "google_kms_crypto_key" "iac_demo" {
  name            = "${local.name_prefix}-crypto-key"
  key_ring        = google_kms_key_ring.iac_demo.id
  rotation_period = "7776000s"
}

resource "google_service_account" "app_runtime" {
  account_id   = "${var.environment}-app-runtime-sa"
  display_name = "App runtime service account for IaC security demo"
  description  = "Least-privilege service account placeholder for future secure deployments."
}

resource "google_storage_bucket" "app_data" {
  name                        = "${local.name_prefix}-app-data"
  location                    = var.bucket_location
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
  labels                      = local.labels

  versioning {
    enabled = true
  }

  encryption {
    default_kms_key_name = google_kms_crypto_key.iac_demo.id
  }
}

resource "google_artifact_registry_repository" "app_images" {
  location      = var.region
  repository_id = "${local.name_prefix}-images"
  description   = "Docker image repository placeholder for future secure deployment."
  format        = "DOCKER"
  labels        = local.labels
}