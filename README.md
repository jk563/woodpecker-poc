# Woodpecker CI Proof of Concept

## Overview

This repository contains a proof of concept (PoC) for deploying and evaluating [Woodpecker CI](https://woodpecker-ci.org/) on AWS infrastructure. Woodpecker is a lightweight, open-source CI/CD platform that provides a simple yet powerful alternative to traditional CI systems.

## Purpose

The goal of this PoC is to:

- Deploy Woodpecker CI on AWS using Terraform
- Evaluate its capabilities for containerized CI/CD workloads
- Test a hybrid architecture with server on Fargate and agents on EC2/ECS
- Assess operational characteristics, performance, and cost
- Document learnings and architectural decisions

## Architecture

The PoC implements a hybrid deployment model:

- **Woodpecker Server**: Runs on AWS Fargate for simplified management
- **Woodpecker Agents**:
  - ECS agents for Docker-in-Docker builds (image building tasks)
  - Fargate agents for non-Docker workloads (tests, deployments, scripts)
- **Database**: Amazon RDS (PostgreSQL) for state persistence
- **Networking**: VPC with public/private subnet architecture
- **Observability**: CloudWatch integration for logs and metrics

For detailed architecture information, see [documentation/architecture-overview.md](documentation/architecture-overview.md).

## Prerequisites

To work with this project, you'll need:

- **AWS Account** with appropriate permissions
- **Terraform** (>= 1.5.0)
- **Just** command runner ([installation guide](https://github.com/casey/just#installation))
- **AWS CLI** configured with credentials
- **Git** for version control

## Quick Start

```bash
# Clone the repository
git clone git@github.com:jk563/woodpecker-poc.git
cd woodpecker-poc

# Initialize Terraform
just init

# Review the infrastructure plan
just plan

# Deploy the infrastructure
just apply
```

For detailed setup instructions, see [documentation/getting-started.md](documentation/getting-started.md).

## Project Structure

```
.
├── documentation/          # Project documentation
├── infrastructure/         # Terraform configuration (to be added)
│   ├── modules/           # Reusable Terraform modules
│   └── environments/      # Environment-specific configurations
├── scripts/               # Helper scripts
├── .gitignore            # Git ignore patterns
├── Justfile              # Command shortcuts (to be added)
└── README.md             # This file
```

## Development Workflow

We follow a standard GitHub Flow workflow:

1. Create a feature branch from `main`
2. Make your changes with descriptive commits
3. Push your branch and open a pull request
4. Address review comments
5. Merge when approved

For more details, see [documentation/development-workflow.md](documentation/development-workflow.md).

## Documentation

- [Getting Started](documentation/getting-started.md) - Setup and installation guide
- [Architecture Overview](documentation/architecture-overview.md) - System design and decisions
- [Development Workflow](documentation/development-workflow.md) - Git workflow and contribution guide

## Contributing

This is a proof of concept project. If you're contributing:

1. Check existing issues before starting work
2. Create a feature branch for your changes
3. Write clear commit messages
4. Update documentation as needed
5. Open a PR with a description of your changes

## License

This project is for evaluation purposes. See individual component licenses for third-party tools.

## Resources

- [Woodpecker CI Documentation](https://woodpecker-ci.org/docs)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Fargate Documentation](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/what-is-fargate.html)
