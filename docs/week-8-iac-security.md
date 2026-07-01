# Week 8: Multi-Cloud IaC Security Report

## Goal

Add Infrastructure as Code security scanning for AWS and GCP Terraform configurations using Checkov.

## Why IaC Security Was Added

Cloud infrastructure can be misconfigured before deployment.

IaC security scanning helps detect risky cloud settings early, before Terraform code is merged or applied.

This project uses Checkov to scan Terraform code statically inside GitHub Actions.

## Scope

This repository scans Terraform code for:

- AWS infrastructure
- GCP infrastructure
- Storage security controls
- Encryption configuration
- Public access prevention
- Logging configuration
- Least-privilege infrastructure patterns

## Important Note

This project does not deploy real cloud resources yet.

No AWS or GCP credentials are required.

The current workflow performs static Terraform security scanning only.

## Repository Structure

```txt
infra/
├── aws/
│   ├── versions.tf
│   ├── variables.tf
│   ├── main.tf
│   └── outputs.tf
│
└── gcp/
    ├── versions.tf
    ├── variables.tf
    ├── main.tf
    └── outputs.tf
```

## AWS Security Controls

| Control | Status |
|---|---|
| S3 public access block | Added |
| S3 versioning | Added |
| S3 KMS encryption | Added |
| S3 access logging | Added |
| Bucket ownership controls | Added |
| KMS key rotation | Added |
| Common resource tagging | Added |

## GCP Security Controls

| Control | Status |
|---|---|
| GCS uniform bucket-level access | Added |
| GCS public access prevention | Added |
| GCS versioning | Added |
| GCS KMS encryption | Added |
| Dedicated service account placeholder | Added |
| Artifact Registry placeholder | Added |
| Common resource labels | Added |

## CI Security Gate

GitHub Actions runs:

1. Terraform format check
2. Checkov scan for AWS Terraform
3. Checkov scan for GCP Terraform
4. Checkov report upload
5. Checkov enforcement gate

The workflow scans:

```txt
infra/aws
infra/gcp
```

## Generated Reports

Reports are uploaded as GitHub Actions artifacts:

```txt
checkov-AWS-report
checkov-GCP-report
```

Each report contains the Checkov JSON output for the scanned cloud folder.

## What Checkov Helps Detect

Checkov can detect risky IaC patterns such as:

- Public storage exposure
- Missing encryption
- Missing logging
- Weak access controls
- Over-permissive cloud configuration
- Missing cloud security best practices

## Validation

Week 8 is complete when:

- Terraform formatting passes
- Checkov AWS scan runs
- Checkov GCP scan runs
- Reports are uploaded as artifacts
- Insecure Terraform configurations are blocked before merge

## Result

This repository now demonstrates multi-cloud IaC security scanning for AWS and GCP using Terraform, Checkov, and GitHub Actions.
