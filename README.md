# Project 03 – AWS Infrastructure Automation using Terraform

## 1. Project Overview

This project provisions AWS infrastructure using reusable Terraform modules.

An Amazon Linux 2023 EC2 instance automatically installs and starts Nginx using EC2 User Data. The project uses Amazon S3 for remote Terraform state.

## 2. Architecture

The infrastructure consists of:

- One custom VPC.
- Two public subnets across two Availability Zones.
- One Internet Gateway.
- One public route table.
- One EC2 instance running Amazon Linux 2023.
- One Elastic IP.
- One Security Group allowing HTTP traffic on port 80.
- One IAM role and instance profile for Systems Manager.
- One S3 bucket for Terraform remote state.

## 3. Repository Structure

- modules/compute/ - EC2, IAM, Security Group and Elastic IP
- modules/networking/ - VPC, subnets, routes and Internet Gateway
- bootstrap/ - Secure S3 state bucket configuration
- .github/workflows/ - GitHub Actions workflow
- screenshots/ - AWS deployment evidence
- backend.tf - Remote state configuration
- main.tf - Root module configuration
- providers.tf - AWS provider configuration
- variables.tf - Input variables
- outputs.tf - Infrastructure outputs


## 4. Security Practices

- No AWS access keys or passwords are embedded in the Terraform code.
- EC2 uses an IAM role and instance profile for Systems Manager.
- SSH port 22 is not exposed.
- HTTP port 80 is enabled for the public demonstration website.
- EC2 requires IMDSv2 tokens.
- The EC2 root volume is encrypted.
- Terraform state and credentials are excluded from Git.

## 5. Terraform Remote State

The project uses an Amazon S3 bucket for remote Terraform state.

- Region: ap-south-1
- State encryption: Enabled
- Bucket versioning: Enabled
- Public access: Blocked
- State locking: S3 lockfile

The existing bucket was created manually in the AWS training account.

The bootstrap/main.tf configuration provides a reproducible Terraform definition for the secure S3 bucket.

Never commit Terraform state files or AWS credentials to GitHub.


## 6. Deployment Instructions

### Prerequisites

- Terraform 1.10.5 or compatible version.
- AWS CLI configured with authorized AWS credentials.
- Access to the target AWS account.

### Step 1: Initialize Terraform

Run: terraform init

### Step 2: Validate the configuration

Run: terraform fmt -check -recursive

Run: terraform validate

### Step 3: Generate the execution plan

Run: terraform plan -out=plan.out

### Step 4: Deploy the infrastructure

After reviewing the plan, run: terraform apply plan.out

### Step 5: Verify the deployment

Run: terraform output

Open the website_url output in a browser to verify the Nginx landing page.

## 7. GitHub Actions CI

The GitHub Actions workflow performs:

- Terraform formatting checks.
- Terraform initialization without the remote backend.
- Terraform configuration validation.

The CI workflow does not automatically deploy AWS resources.

Authenticated plan and apply automation requires a separately configured AWS OIDC trust relationship and appropriate IAM permissions.

## 8. Deployment Evidence

The screenshots directory is reserved for AWS deployment evidence.

The terraform-apply-evidence.txt file contains the deployment output summary.

## 9. Cleanup

When the infrastructure is no longer required, review the destruction plan before removing resources.

Run: terraform plan -destroy

Run: terraform destroy

Do not delete the remote state bucket before completing infrastructure cleanup.

