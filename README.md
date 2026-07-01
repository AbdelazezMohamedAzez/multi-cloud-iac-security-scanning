# Multi-Cloud IaC Security Scanning

A hands-on DevSecOps project for scanning AWS and GCP Terraform infrastructure code using Checkov and GitHub Actions.

## Project Goal

This repository demonstrates how Infrastructure as Code can be scanned before deployment to detect insecure cloud configurations early in the CI/CD lifecycle.

The project focuses on:

- AWS Terraform security scanning
- GCP Terraform security scanning
- Checkov-based IaC security gates
- GitHub Actions automation
- Multi-cloud security reporting
- Documentation for findings and remediation

## What This Project Includes

- Terraform baseline for AWS
- Terraform baseline for GCP
- Checkov IaC scanning
- GitHub Actions CI workflow
- Terraform formatting validation
- Multi-cloud security reports
- Security documentation
- Documented handling of Checkov findings and exceptions

## Tech Stack

| Area | Tool |
|---|---|
| Infrastructure as Code | Terraform |
| AWS IaC | AWS Provider |
| GCP IaC | Google Provider |
| IaC Security | Checkov |
| CI/CD | GitHub Actions |
| Documentation | Markdown |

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

docs/
└── week-8-iac-security.md

.github/
└── workflows/
    └── iac-security.yml
```

## Security Scope

This project does not deploy real cloud resources yet.

No AWS or GCP credentials are required for the current workflow.

The goal is to scan Terraform code statically before deployment and block risky Infrastructure as Code changes before merge.

## AWS Security Baseline

The AWS Terraform example includes:

- S3 bucket public access blocking
- S3 versioning
- S3 KMS encryption
- S3 access logging
- S3 lifecycle configuration
- S3 event notifications
- S3 cross-region replication
- Replica S3 buckets
- Bucket ownership controls
- KMS key rotation
- KMS key policy definition
- Common resource tagging

## GCP Security Baseline

The GCP Terraform example includes:

- GCS uniform bucket-level access
- GCS public access prevention
- GCS versioning
- GCS KMS encryption
- GCS access logging
- Dedicated audit log bucket
- KMS key deletion protection using Terraform lifecycle rules
- Dedicated service account placeholder
- Artifact Registry repository placeholder
- Artifact Registry customer-managed encryption key
- Common resource labels

## CI/CD Pipeline

The GitHub Actions workflow runs:

1. Terraform formatting check
2. Checkov scan for AWS Terraform
3. Checkov scan for GCP Terraform
4. Checkov report upload
5. Checkov security gate enforcement

The pipeline fails when Checkov detects unresolved IaC security findings.

## Reports

Generated reports are uploaded as GitHub Actions artifacts:

```txt
checkov-AWS-report
checkov-GCP-report
```

These reports provide evidence for:

- IaC security review
- Cloud misconfiguration triage
- Portfolio documentation
- Interview demonstration
- Security gate validation

## Checkov Results

Current workflow status:

```txt
Terraform Format Check: Passed
Checkov AWS Scan: Passed
Checkov GCP Scan: Passed
```

The project was updated based on real Checkov findings, including:

- AWS S3 cross-region replication
- AWS S3 event notifications
- AWS S3 lifecycle configuration
- AWS KMS key policy definition
- GCP KMS deletion protection
- GCP bucket access logging
- GCP Artifact Registry encryption with a customer-managed key

One documented exception exists for the final GCP audit log sink bucket to avoid recursive logging chains.

## Documentation

The Week 8 IaC security report is available here:

```txt
docs/week-8-iac-security.md
```

## Current Status

- AWS Terraform baseline added
- GCP Terraform baseline added
- Checkov workflow added
- Terraform format check added
- IaC security report added
- Checkov AWS scan passing
- Checkov GCP scan passing
- Reports uploaded as GitHub Actions artifacts
- No cloud credentials required

## Related Project

This repository is part of a larger DevSecOps portfolio.

Main application security pipeline:

- [Secure DevSecOps Starter](https://github.com/AbdelazezMohamedAzez/secure-devsecops-starter)

## Next Improvements

- Add Terraform modules
- Add Terraform plan scanning
- Add custom Checkov policies
- Add OPA/Conftest policy-as-code examples
- Connect this project to secure cloud deployment workflows
