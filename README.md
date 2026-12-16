# AWS Landing Zone with Terraform

![Terraform Version](https://img.shields.io/badge/terraform-%3E%3D1.10-blue)
![AWS Provider](https://img.shields.io/badge/AWS-Provider%206.x-orange)

A Terraform project to deploy a free-tier compliant AWS landing zone with VPC networking, EC2 compute, and centralized logging.

## Project Phases

### Phase 1: Development Environment Setup
**Objective**: Manual deployment of core infrastructure in dev environment

#### Resources Created:
- VPC with public subnets
- Internet Gateway
- Route tables and associations

#### How to Deploy:
```bash
cd environments/dev
terraform init -backend-config=backend.hcl -backend-config="bucket=terraform-state-<account id>"
terraform plan
terraform apply
```

### Phase 2: Compute and Logging
**Objective**: Add EC2 instances and centralized logging

#### Resources Added:
- EC2 instances (t2.micro)
- Security Groups
- VPC Flow Logs to S3
- CloudWatch logging

#### Implementation:
```bash
# After Phase 1 completes
terraform apply -target=module.compute
terraform apply -target=module.logging
```

### Phase 3: Production Environment
**Objective**: Deploy production infrastructure with isolation

#### Key Differences from Dev:
- Separate VPC CIDR (10.1.0.0/16)
- Stricter security configurations
- Environment-specific tagging

#### Deployment:
```bash
cd environments/prod
terraform init -backend-config=backend.hcl -backend-config="bucket=terraform-state-<account id>"
terraform apply
```

### Phase 4: CI/CD with GitHub Actions
**Objective**: Automate deployments via GitHub workflows

#### Features:
- Every pull request to `main` gets `fmt`, `validate` and a `plan` for dev and prod
- Nothing runs on push, so merging changes nothing in AWS
- Apply only by hand from `main`: **Actions → Terraform → Run workflow**, pick the environment and `apply`
- State in S3 (one key per environment) with S3 native locking

#### Setup:
1. Add AWS credentials to GitHub Secrets:
   - `AWS_ACCESS_KEY_ID`
   - `AWS_SECRET_ACCESS_KEY`

2. Run `remote_state_S3.sh` once to create the state bucket, then set the repository variable `TF_STATE_BUCKET` to its name (`terraform-state-<account id>`).

3. Optional: add required reviewers to the `dev` and `prod` GitHub environments to get an approval step before apply.

## Project Structure

```
aws-landing-zone/
├── environments/
│   ├── dev/          # Development environment
│   │   ├── backend.hcl
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── variables.tf
│   │   └── versions.tf
│   │
│   ├── prod/         # Production environment
│   │   ├── backend.hcl
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── variables.tf
│   │   └── versions.tf
│   │
│   └── modules/      # Reusable components
│       ├── networking/
│       ├── compute/
│       └── logging/
│
├── .github/
│   └── workflows/    # CI/CD pipelines
│       └── terraform.yml
│
└── README.md
```

## Prerequisites

- Terraform >= 1.10
- AWS Account with IAM permissions
- AWS CLI configured
- GitHub repository

## Project Workflow
![project_workflow](diagrams/aws_landing_zone_architecture.png)

## Getting Started

1. Clone the repository:
```bash
git clone https://github.com/98-Anas/aws_landing_zone.git
cd aws_landing_zone
```

2. Initialize Terraform:
```bash
cd environments/dev
terraform init -backend-config=backend.hcl -backend-config="bucket=terraform-state-<account id>"
```

3. Deploy development environment:
```bash
terraform apply
```

## Best Practices

1. **State Management**:
   - Never commit `.tfstate` files
   - Use the S3 backend with S3 native locking (`use_lockfile`)

2. **Security**:
   - Restrict IAM permissions in production
   - Use environment variables for secrets

3. **Cost Control**:
   - Monitor Free Tier usage
   - Set AWS billing alerts

## Cleanup

To destroy all resources:
```bash
terraform destroy
```