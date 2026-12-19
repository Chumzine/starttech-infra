# StartTech Infrastructure

This repository contains the Terraform configuration for deploying the StartTech application infrastructure on AWS.

## Architecture

The infrastructure is designed with the following AWS services:

- **VPC:** A `10.0.0.0/16` network across two Availability Zones, with public and private subnets.
- **Internet Gateway and NAT Gateway:** The Internet Gateway provides internet connectivity for public subnets. A single NAT Gateway provides outbound internet access for resources in private subnets across both Availability Zones.
- **Amazon EKS:** Hosts the Go backend using Kubernetes 1.34 and a managed node group with two `t3.medium` instances.
- **Amazon ECR:** Stores backend Docker images.
- **Amazon S3:** Stores the frontend build files in a private bucket.
- **Application Load Balancer:** Routes HTTP traffic to the backend through Kubernetes NodePort `30080`.
- **Amazon CloudFront:** Serves the frontend over HTTPS and forwards `/api/*` requests to the backend. It uses Origin Access Control (OAC) for the S3 origin and redirects SPA 403/404 errors to `/index.html`.
- **Amazon ElastiCache:** Provides a private Redis cache with encryption in transit and at rest.

CloudFront uses two origins: `S3-Frontend` and `ALB-Backend`. API caching is disabled, with headers, cookies and query strings forwarded to the backend.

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
│   │   ├── networking/
│   │   ├── eks/
│   │   ├── storage/
│   │   ├── cdn/
│   │   └── database/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   └── terraform.tfvars.example
├── terraform-bootstrap/
├── .gitignore
└── README.md
```

## Terraform Modules

| Module | Responsibility |
|---|---|
| networking | VPC, subnets, gateways and routing |
| eks | EKS cluster, IAM roles and managed node group |
| storage | Frontend S3 bucket and backend ECR repository |
| cdn | Application Load Balancer and CloudFront distribution |
| database | ElastiCache Redis and security group |

## Prerequisites

- An AWS account with the required permissions.
- Terraform 1.17.0 or compatible version.
- AWS CLI.
- Git.

Check the installed tools:

```bash
terraform version
aws --version
git --version
aws sts get-caller-identity
```

## Configuration and Deployment

1. Clone the repository:

```bash
git clone https://github.com/Chumzine/starttech-infra.git
cd starttech-infra
```

2. Configure Terraform variables:

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
```

Update the values, including a globally unique S3 bucket name.

3. Initialise and validate Terraform:

```bash
cd terraform
terraform init
terraform fmt -check -recursive
terraform validate
```

4. Review the proposed infrastructure changes:

```bash
terraform plan
```

5. Deploy after approving the reviewed plan:

```bash
terraform apply
```

The deployment workflow also runs formatting checks, validation and Terraform apply automatically when Terraform files are pushed to the `main` branch.

## Terraform State

The `terraform-bootstrap/` directory contains the configuration for the remote S3 state bucket.

The state bucket is configured with versioning, encryption, public access blocking and protection against accidental destruction.

The main Terraform configuration uses remote state storage to support consistent infrastructure management.

The bootstrap state bucket is managed separately and should be retained when destroying the application infrastructure.

## CI/CD

The GitHub Actions workflow is located at:

`.github/workflows/infrastructure-deploy.yml`

It uses GitHub Actions OIDC to authenticate with AWS without storing long-lived AWS access keys.

On Terraform changes pushed to `main`, the workflow checks formatting, initialises Terraform, validates the configuration and applies the infrastructure. Pull requests run formatting checks and validation without applying changes. Manual workflow dispatch is available but does not currently trigger Terraform apply.

## Security and Cost

- Keep AWS credentials, application secrets, `.env` files and real `.tfvars` files out of Git.
- Do not commit Terraform state or plan files.
- Use least-privilege IAM permissions.
- Keep the frontend S3 bucket private.
- Restrict Redis inbound traffic on port 6379 to the dedicated EKS worker-node security group.
- Review Terraform plans before deployment.

EKS, EC2, NAT Gateway, ElastiCache and the Application Load Balancer incur AWS charges. Destroy temporary infrastructure when it is no longer required, while preserving the Terraform state bucket and repository files.

## Project Status

The StartTech AWS infrastructure has been successfully provisioned using Terraform and deployed through GitHub Actions.

The deployed environment includes:

- A VPC with public and private subnets across two Availability Zones.
- An Amazon EKS cluster running Kubernetes 1.34 with a managed node group.
- Amazon ECR for backend container images.
- An Application Load Balancer routing traffic to the backend Kubernetes service.
- Amazon S3 and CloudFront for frontend hosting and content delivery.
- Amazon ElastiCache Redis in private subnets.

Both the infrastructure and application CI/CD workflows have completed successfully. The frontend is accessible through CloudFront, and backend authentication has been tested successfully.

Infrastructure provisioning, automated deployment and initial application integration have been verified. Further application-level functional testing remains ongoing.

The Terraform state bucket is maintained separately from the application infrastructure to preserve remote state.