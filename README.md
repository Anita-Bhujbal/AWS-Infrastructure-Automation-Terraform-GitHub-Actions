# Project 03 – AWS Infrastructure Automation using Terraform and GitHub Actions

## 1. Project Overview

This project automates AWS infrastructure provisioning using Terraform, reusable modules and GitHub Actions.

The infrastructure includes a custom VPC, public subnets, networking components and an Amazon Linux 2023 EC2 instance.

Nginx is automatically installed and started using EC2 User Data.

Terraform uses Amazon S3 for remote state storage, with encryption, versioning and state locking.

GitHub Actions provides an automated deployment pipeline using AWS OIDC authentication, separate IAM roles for planning and deployment, encrypted Terraform plan artifacts and manual production approval.

## 2. Architecture

### AWS Infrastructure

- One custom VPC.
- Two public subnets across two Availability Zones.
- One Internet Gateway.
- One public route table.
- Two route table associations.
- One EC2 instance running Amazon Linux 2023.
- One Elastic IP.
- One Security Group allowing HTTP traffic on port 80.
- One IAM role and instance profile for Systems Manager.
- One S3 bucket for Terraform remote state.

### Deployment Architecture

1\. Developer pushes Terraform code to the GitHub repository.

2\. GitHub Actions runs Terraform CI checks.

3\. The Terraform AWS Deployment workflow is triggered manually.

4\. GitHub authenticates with AWS using OIDC.

5\. The Plan IAM role executes Terraform plan.

6\. The encrypted plan is uploaded as a GitHub Actions artifact.

7\. GitHub waits for approval through the production environment.

8\. The Apply IAM role authenticates with AWS.

9\. Terraform applies the saved plan.

10\. GitHub Actions verifies the Nginx website using HTTP.

## 3. Repository Structure

```text

project\_03\_implementation/

│

├── .github/

│   └── workflows/

│       ├── terraform.yml

│       └── terraform-deploy.yml

│

├── bootstrap/

│   ├── main.tf

│   └── .terraform.lock.hcl

│

├── modules/

│   ├── compute/

│   │   ├── main.tf

│   │   ├── outputs.tf

│   │   ├── user\_data.sh

│   │   └── variables.tf

│   │

│   └── networking/

│       ├── main.tf

│       ├── outputs.tf

│       └── variables.tf

│

├── screenshots/

│

├── backend.tf

├── main.tf

├── providers.tf

├── variables.tf

├── outputs.tf

├── terraform.tfvars.example

├── .gitignore

└── README.md

```

## 4. Security Practices

- No permanent AWS access keys are stored in GitHub.
- GitHub Actions authenticates with AWS using OIDC.
- Separate IAM roles are used for Terraform Plan and Apply.
- IAM trust policies restrict access to the GitHub repository and intended branch/environment.
- GitHub production environment requires manual approval.
- Terraform plan artifacts are encrypted using GPG AES-256.
- EC2 uses an IAM role and instance profile for Systems Manager.
- SSH port 22 is not exposed.
- HTTP port 80 is enabled for the public demonstration website.
- EC2 requires IMDSv2 tokens.
- The EC2 root volume is encrypted.
- S3 state bucket versioning and AES-256 encryption are enabled.
- S3 public access is blocked.
- S3 lockfile-based state locking is enabled.
- Terraform state files and AWS credentials are excluded from Git.

## 5. Terraform Remote State

The project uses Amazon S3 for remote Terraform state storage.

Configuration:

- Region: ap-south-1
- State bucket: project03-tfstate-359850485215-ap-south-1
- State key: project-03/terraform.tfstate
- Encryption: AES-256
- Versioning: Enabled
- Public access: Blocked
- State locking: S3 lockfile

The S3 bucket was created manually using AWS CLI in the training account.

The `bootstrap/main.tf` configuration provides a reproducible Terraform definition for creating the secure state bucket.

The main Terraform configuration uses the S3 remote backend defined in `backend.tf`.

Never commit Terraform state files, plan files or AWS credentials to GitHub.

## 6. Terraform Modules

### Networking Module

Provisions:

- VPC
- Two public subnets
- Internet Gateway
- Public route table
- Route table associations

### Compute Module

Provisions:

- Amazon Linux 2023 AMI lookup
- Security Group
- IAM role
- IAM policy attachment for Systems Manager
- EC2 instance profile
- EC2 instance
- Elastic IP

The EC2 User Data script installs and starts Nginx automatically.

## 7. GitHub Actions CI/CD

The project contains two GitHub Actions workflows.

### 7.1 Terraform CI

File: `.github/workflows/terraform.yml`

Triggered by:

- Push to main
- Pull requests targeting main
- Manual workflow dispatch

Pipeline steps:

1\. Checkout repository.

2\. Install Terraform.

3\. Check Terraform formatting.

4\. Initialize Terraform without the remote backend.

5\. Validate Terraform configuration.

### 7.2 Terraform AWS Deployment

File: `.github/workflows/terraform-deploy.yml`

Triggered manually through GitHub Actions.

*\*Plan job:\*\*

1\. Checkout the main branch commit.

2\. Configure AWS credentials using OIDC and the Plan IAM role.

3\. Verify AWS identity.

4\. Run Terraform formatting checks.

5\. Initialize the S3 backend.

6\. Validate Terraform configuration.

7\. Generate the Terraform execution plan.

8\. Encrypt the plan using GPG AES-256.

9\. Upload the encrypted plan artifact.

*\*Apply job:\*\*

1\. Wait for the production environment approval.

2\. Download the encrypted plan artifact.

3\. Decrypt the plan using the GitHub Actions secret.

4\. Configure AWS credentials using OIDC and the Apply IAM role.

5\. Initialize Terraform.

6\. Apply the saved Terraform plan.

7\. Display Terraform outputs.

8\. Verify the Nginx website using curl.

### GitHub Configuration

Repository variables:

- `AWS\_PLAN\_ROLE\_ARN`
- `AWS\_APPLY\_ROLE\_ARN`

Repository secret:

- `TFPLAN\_PASSPHRASE`

GitHub environment:

- `production`
- Required reviewer enabled.
- Deployments restricted to the `main` branch.

AWS authentication uses the GitHub OIDC identity provider:

`token.actions.githubusercontent.com`

No permanent AWS access keys are required by the deployment workflow.

## 8. Successful Deployment Results

The infrastructure was successfully deployed through GitHub Actions in the AWS Mumbai region (`ap-south-1`).

Terraform deployment result:

```text

Apply complete!

Resources: 13 added, 0 changed, 0 destroyed.

```

Deployment verification:

- GitHub OIDC authentication: Successful.
- Terraform formatting: Successful.
- Terraform initialization: Successful.
- Terraform validation: Successful.
- Terraform plan: Successful.
- Encrypted plan artifact upload: Successful.
- Production approval: Successful.
- Terraform apply: Successful.
- Nginx website verification: Successful.
- S3 remote state verification: Successful.

The deployed Nginx landing page displays:

*\*Welcome to Project 03\*\*

AWS Infrastructure Provisioned Using Terraform.

The website was verified automatically by the GitHub Actions deployment workflow.

## 9. Deployment Evidence

The `screenshots/` directory contains AWS console and deployment evidence.

Recommended evidence to include:

- VPC and subnet creation.
- Internet Gateway and route table.
- EC2 instance running.
- Security Group configuration.
- Elastic IP allocation.
- IAM role and permissions.
- S3 bucket configuration and versioning.
- GitHub Actions Terraform CI success.
- GitHub Actions Terraform Plan success.
- Production approval.
- GitHub Actions Terraform Apply success.
- Nginx website verification.

The `terraform-apply-evidence.txt` file should contain the latest deployment outputs.

Do not include passwords, secret values, AWS credentials or unencrypted Terraform plans in the repository.

## 10. Cleanup

When the infrastructure is no longer required, review the Terraform destruction plan before removing resources.

```bash

terraform init

terraform plan -destroy

terraform destroy

```

Use an AWS identity with the required permissions.

Do not delete the S3 remote state bucket before infrastructure cleanup is complete.

After destroying the infrastructure, verify that no project resources remain. Back up the state if needed before removing the backend bucket.

## 11. Technologies Used

- AWS VPC
- Amazon EC2
- Amazon EBS
- Amazon S3
- AWS IAM
- AWS Elastic IP
- Terraform
- Git and GitHub
- GitHub Actions
- GitHub OIDC
- GPG encryption
- Nginx
- Amazon Linux 2023
- AWS Systems Manager
