# terraform-lab
# AWS DevSecOps Infrastructure Lab

## Project Overview

This project is a hands-on AWS DevSecOps learning lab focused on building cloud infrastructure with Terraform and identifying security misconfigurations through automated security scanning.

The goal is to demonstrate Infrastructure as Code (IaC), cloud security best practices, and the integration of security checks into a development workflow.

**Project status:** In progress

## Technologies Used

- **Terraform** — Infrastructure as Code
- **AWS** — Cloud infrastructure provider
- **Checkov** — Infrastructure as Code security scanning
- **Git and GitHub** — Source control and project documentation
- **GitHub Actions** — Planned CI/CD security automation

## Infrastructure Defined

The Terraform configuration currently defines the following AWS resources:

| Resource | Purpose |
|---|---|
| Amazon S3 bucket | Storage |
| S3 public access block | Prevent public bucket access |
| S3 server-side encryption | Encrypt stored data |
| S3 versioning | Preserve object versions |
| VPC | Isolated network |
| Subnet | Network segmentation |
| Security group | Network traffic controls |

## Security Scanning

Checkov is being used to scan the Terraform configuration for potential security issues and cloud security best-practice gaps.

### Initial Security Assessment

The initial Checkov scan produced the following results:

| Result | Checks |
|---|---:|
| Passed | 16 |
| Failed | 10 |
| Skipped | 0 |
| Resources scanned | 7 |

These results represent the initial assessment before remediation.

Some findings relate to security configuration, while others relate to additional hardening or recommended AWS features. Findings will be reviewed and addressed based on their relevance to this lab.

## Project Roadmap

- [x] Create initial Terraform infrastructure configuration
- [x] Install and configure Terraform
- [x] Install Checkov
- [x] Run an initial Checkov security scan
- [x] Record initial security scan results
- [ ] Review and remediate security findings
- [ ] Run Checkov again and compare results
- [ ] Add GitHub Actions workflow for automated Terraform security scanning
- [ ] Document the final security improvements

## Running the Project Locally

This project is currently being developed and tested locally. AWS deployment has not yet been performed.

### Format Terraform files

```bash
terraform fmt -recursive
```

### Initialize Terraform

```bash
terraform init
```

### Validate Terraform configuration

```bash
terraform validate
```

### Run Checkov security scan

```bash
checkov -d . --framework terraform
```

## Learning Objectives

This project is intended to demonstrate practical experience with:

- Infrastructure as Code using Terraform.
- AWS networking and storage configuration.
- Cloud security principles.
- Infrastructure security scanning using Checkov.
- Identifying and remediating IaC security findings.
- Version control using Git and GitHub.
- Automating security checks through CI/CD.

## Disclaimer

This is a learning project and is not intended for production use. The infrastructure has not been deployed to AWS. Security findings and remediation work are being documented as part of the learning process.
