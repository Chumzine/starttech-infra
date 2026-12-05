# StartTech Infrastructure

Infrastructure as Code (IaC) project for the StartTech application deployment assessment.

The project uses Terraform to provision and manage AWS infrastructure for a containerised backend and static frontend application.

## Architecture

The planned AWS architecture includes:

- **Amazon VPC:** A dedicated VPC with public and private subnets across two Availability Zones.
- **Internet Gateway:** Provides internet connectivity for public subnets.
- **NAT Gateways:** One per Availability Zone, allowing resources in private subnets to access the internet.
- **Amazon EKS:** Managed Kubernetes cluster running the backend application.
- **Amazon ECR:** Private container registry for backend Docker images.
- **Amazon S3:** Private bucket for frontend build files.
- **Amazon CloudFront:** Serves the frontend through an S3 origin and routes API requests to the backend Application Load Balancer.
- **Application Load Balancer:** Receives backend HTTP traffic and forwards it to the EKS worker nodes.
- **Amazon ElastiCache:** Redis cache deployed in private subnets.

## Repository Structure

```text
starttech-infra/
├── .github/
│   └── workflows/
│       └── infrastructure-deploy.yml
├── scripts/
│   └── deploy-infrastructure.sh
├── terraform/
│   ├── modules/
│   │   ├── cdn/
│   │   ├── database/
│   │   ├── eks/
│   │   ├── networking/
│   │   └── storage/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   ├── versions.tf
│   └── terraform.tfvars.example
├── terraform-bootstrap/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── versions.tf
├── .gitignore
└── README.md

Prerequisites
Install and configure the following tools:
- Terraform 1.17.0 or a compatible version.
- AWS CLI.
- Git.
- An AWS account with the IAM permissions required to provision the infrastructure.
The AWS CLI must be configured with an authorised identity in the eu-north-1 region.

Check your local installations:
terraform version
aws --version
git --version
aws sts get-caller-identity


Terraform Configuration
The main Terraform configuration is located in terraform/.

The infrastructure is organised into reusable modules:
ModuleResponsibility
networkingVPC, public/private subnets, Internet Gateway, NAT Gateways and routing
eksEKS cluster, IAM roles and managed node group
storageFrontend S3 bucket and backend ECR repository
databaseRedis ElastiCache replication group and security group
cdnApplication Load Balancer, CloudFront distribution and S3 origin access

Configure variables
Create a local variables file from the example:
cp terraform/terraform.tfvars.example terraform/terraform.tfvars


Edit terraform/terraform.tfvars and provide a globally unique frontend S3 bucket name.

Do not commit terraform.tfvars. It is excluded by .gitignore.
Initialise and validate
From the repository root:
cd terraform
terraform init
terraform fmt -recursive
terraform validate


Review an infrastructure plan
terraform plan


Review all proposed changes before applying them.

Important: Applying the main configuration creates chargeable AWS resources, including EKS, NAT Gateways, ElastiCache and an Application Load Balancer.
Terraform State
The terraform-bootstrap/ directory contains a separate Terraform configuration for creating the S3 bucket intended to store the main infrastructure's remote state.

The planned state bucket includes:
- S3 versioning.
- Server-side encryption.
- Public access blocking.
- Bucket ownership controls.
- Terraform protection against accidental destruction.
The bootstrap configuration has been prepared but the bucket has not yet been created. The main Terraform configuration must be connected to the remote state backend before automated infrastructure deployment is enabled.

Terraform state files and local provider caches must never be committed to this repository.
Continuous Integration and Deployment
The GitHub Actions workflow is:

.github/workflows/infrastructure-deploy.yml

The current workflow:
1. Runs on relevant Terraform changes to the main branch.
2. Runs for pull requests targeting main.
3. Supports manual execution.
4. Checks Terraform formatting.
5. Initialises Terraform without a remote backend.
6. Validates the Terraform configuration.
The workflow does not currently apply infrastructure. AWS OIDC authentication and remote state configuration must be completed before deployment automation is enabled.
Deployment Script
The deployment helper is located at:

scripts/deploy-infrastructure.sh

It is intended for controlled local infrastructure deployment after remote state has been configured.

Follow the deployment instructions in this README and review the Terraform plan before approving any infrastructure changes.
Security Considerations
- Do not commit AWS credentials, access keys, private keys or application secrets.
- Do not commit .env files or real .tfvars files.
- Do not commit Terraform state or plan files.
- Use IAM roles with least-privilege permissions.
- Prefer GitHub Actions OIDC authentication over long-lived AWS access keys.
- Keep the frontend S3 bucket private and serve its content through CloudFront.
- Review IAM policies and security group rules before deployment.
Cost Considerations
The infrastructure contains resources that incur ongoing charges while running.

In particular:
- EKS control plane.
- EC2 worker nodes.
- NAT Gateways and associated data processing.
- Application Load Balancer.
- ElastiCache Redis.
- CloudFront requests and data transfer.
- S3 storage and requests.
Review AWS pricing for the selected region before deployment. Monitor resource usage and destroy resources when they are no longer required, after safely backing up any required data and Terraform state.
Project Status
This repository is under development for the StartTech infrastructure assessment.

The Terraform modules have been created and validated locally. The remote state bucket, AWS deployment, GitHub OIDC authentication and full application CI/CD integration are still pending.

No main application infrastructure deployment is represented as completed by this repository's current configuration.