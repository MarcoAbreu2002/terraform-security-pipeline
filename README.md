# Terraform Security Scanning Pipeline

This project demonstrates Infrastructure-as-Code (IaC) security scanning using Terraform and Checkov.

## Tools Used

- Terraform
- Checkov
- GitHub Actions

## Project Structure

terraform-security-pipeline/
│
├── vulnerable-terraform/
│   └── main.tf
│
├── secure-terraform/
│   └── main.tf
│
├── scan-reports/
│   ├── vulnerable-report.json
│   └── secure-report.json

## What This Project Demonstrates

- Detection of cloud misconfigurations
- Automated infrastructure security scanning
- Remediation of insecure infrastructure

## Example Vulnerabilities

- Public S3 buckets
- Open SSH access
- Missing encryption
- Lack of versioning
- Missing access logging

## Scanner

Checkov was used to analyze Terraform code and identify security risks.

## Results

Vulnerable infrastructure produced multiple failed security checks.  
After remediation, the number of failed checks was significantly reduced.
