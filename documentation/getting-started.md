# Getting Started

This guide will help you set up the Woodpecker CI PoC environment from scratch.

## Prerequisites

Before you begin, ensure you have the following installed and configured:

### Required Tools

- **AWS CLI** (version 2.x or later)
  ```bash
  aws --version
  ```

- **Terraform** (version 1.5.0 or later)
  ```bash
  terraform --version
  ```

- **Just** command runner
  ```bash
  just --version
  ```

  If not installed, see the [Just installation guide](https://github.com/casey/just#installation).

- **Git**
  ```bash
  git --version
  ```

### AWS Account Setup

1. **AWS Credentials**: Ensure your AWS CLI is configured with appropriate credentials
   ```bash
   aws configure
   ```

2. **Required Permissions**: Your AWS user/role should have permissions to create:
   - VPC and networking resources
   - ECS/Fargate services
   - RDS databases
   - IAM roles and policies
   - S3 buckets (for Terraform state)
   - CloudWatch logs and metrics

## Installation Steps

### 1. Clone the Repository

```bash
git clone git@github.com:jk563/woodpecker-poc.git
cd woodpecker-poc
```

### 2. Initialize Terraform

Initialize the Terraform workspace and download required providers:

```bash
just init
```

This will:
- Initialize the Terraform backend
- Download AWS provider plugins
- Set up the workspace

### 3. Review the Infrastructure Plan

Before applying changes, review what will be created:

```bash
just plan
```

This generates a detailed plan showing all resources that will be created, modified, or destroyed.

### 4. Deploy the Infrastructure

Once you're satisfied with the plan, deploy the infrastructure:

```bash
just apply
```

This will:
- Create VPC and networking resources
- Deploy RDS database for Woodpecker
- Launch Woodpecker server on Fargate
- Set up agent infrastructure
- Configure security groups and IAM roles

### 5. Verify Deployment

After deployment completes, verify the resources:

```bash
# Check ECS services
aws ecs list-services --cluster woodpecker-poc

# Check RDS instance
aws rds describe-db-instances --db-instance-identifier woodpecker-poc
```

## Configuration

### Environment Variables

The PoC uses Terraform variables for configuration. You can customize settings by creating a `terraform.tfvars` file in the `infrastructure/environments/poc/` directory:

```hcl
# Example terraform.tfvars
environment = "poc"
aws_region  = "eu-west-2"
db_instance_class = "db.t3.small"
```

### Secrets Management

Sensitive values (database passwords, API tokens) should be managed through:
- AWS Secrets Manager
- Environment variables (for local development)
- GitHub Secrets (for CI/CD)

**Never commit secrets to version control.**

## Common Tasks

### Start/Stop Database (Cost Optimization)

The RDS instance can be stopped when not in use to save costs:

```bash
# Stop the database
just db-stop

# Start the database
just db-start
```

### Update Infrastructure

To apply infrastructure changes:

```bash
# Review changes
just plan

# Apply updates
just apply
```

### Destroy Infrastructure

To tear down all resources:

```bash
just destroy
```

**Warning**: This will permanently delete all resources. Ensure you have backups of any important data.

## Troubleshooting

### Common Issues

**Issue**: Terraform initialization fails
```
Solution: Check your AWS credentials and network connectivity
```

**Issue**: RDS creation timeout
```
Solution: RDS instances can take 10-15 minutes to create. Be patient or check AWS console for errors.
```

**Issue**: ECS service fails to start
```
Solution: Check CloudWatch logs for the service. Common issues include incorrect IAM permissions or networking configuration.
```

### Getting Help

- Check the [Woodpecker CI documentation](https://woodpecker-ci.org/docs)
- Review AWS service documentation
- Check CloudWatch logs for detailed error messages
- Review GitHub issues in this repository

## Next Steps

Once your infrastructure is deployed:

1. Access the Woodpecker UI (URL provided in Terraform outputs)
2. Configure your first repository
3. Set up agents and run your first pipeline
4. Review the [Architecture Overview](architecture-overview.md) to understand the system design

## Useful Commands

```bash
# Format Terraform files
just fmt

# Validate Terraform configuration
just validate

# View Terraform state
terraform state list

# Get specific resource details
terraform state show <resource_name>
```
