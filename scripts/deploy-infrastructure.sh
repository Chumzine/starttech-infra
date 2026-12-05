#!/usr/bin/env bash

set -Eeuo pipefail

# Resolve the repository and Terraform directories.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
TERRAFORM_DIR="${PROJECT_ROOT}/terraform"

echo "=========================================="
echo "       StartTech Infrastructure Deploy"
echo "=========================================="

# Check that Terraform is installed.
if ! command -v terraform >/dev/null 2>&1; then
  echo "ERROR: Terraform is not installed or not in PATH."
  exit 1
fi

# Require a local variables file.
if [[ ! -f "${TERRAFORM_DIR}/terraform.tfvars" ]]; then
  echo "ERROR: terraform/terraform.tfvars was not found."
  echo "Copy terraform.tfvars.example and configure the required values first."
  exit 1
fi

# Require an S3 remote backend before allowing deployment.
if ! grep -R -E 'backend[[:space:]]+"s3"' \
  --include='*.tf' "${TERRAFORM_DIR}" >/dev/null 2>&1; then
  echo "ERROR: An S3 remote backend has not been configured."
  echo "Configure and initialise the remote backend before deployment."
  exit 1
fi

cd "${TERRAFORM_DIR}"

# Check formatting without silently changing files.
echo
echo "Checking Terraform formatting..."
terraform fmt -check -recursive

# Initialise the configured backend and providers.
echo
echo "Initialising Terraform..."
terraform init -input=false

# Validate the configuration.
echo
echo "Validating Terraform configuration..."
terraform validate

# Keep the plan outside the repository.
PLAN_DIR="$(mktemp -d)"
PLAN_FILE="${PLAN_DIR}/starttech.tfplan"
trap 'rm -rf "${PLAN_DIR}"' EXIT

echo
echo "Generating Terraform plan..."
terraform plan -input=false -var-file=terraform.tfvars -out="${PLAN_FILE}"

echo
echo "Review the plan above before proceeding."
read -r -p "Apply these infrastructure changes? Type yes to continue: " CONFIRMATION

if [[ "${CONFIRMATION}" != "yes" ]]; then
  echo "Deployment cancelled. No infrastructure changes were applied."
  exit 0
fi

echo
echo "Applying the approved Terraform plan..."
terraform apply -input=false "${PLAN_FILE}"

echo
echo "Infrastructure deployment completed."