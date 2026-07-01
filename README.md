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

- Terraform structure for AWS
- Terraform structure for GCP
- Checkov IaC scanning
- GitHub Actions CI workflow
- Multi-cloud security reports
- Terraform formatting validation
- Security documentation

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
└── gcp/

docs/

.github/
└── workflows/
```

## Security Scope

This project does not deploy real cloud resources yet.

No AWS or GCP credentials are required for the current workflow.

The goal is to scan Terraform code statically before deployment.

## Current Status

- Repository initialized
- Git ignore rules added for Terraform state and secrets
- AWS Terraform baseline planned
- GCP Terraform baseline planned
- Checkov workflow planned

## Next Improvements

- Add AWS Terraform secure baseline
- Add GCP Terraform secure baseline
- Add Checkov GitHub Actions workflow
- Upload Checkov reports as artifacts
- Document IaC findings and remediation
