# Architecture Overview

This document provides a high-level overview of the Woodpecker CI PoC architecture on AWS.

## System Context

The Woodpecker CI PoC is designed to evaluate Woodpecker as a lightweight, containerized CI/CD platform running on AWS infrastructure. The system is architected to be:

- **Scalable**: Agents can scale based on workload
- **Cost-effective**: Uses serverless (Fargate) where appropriate
- **Maintainable**: Infrastructure as Code with Terraform
- **Observable**: Integrated with CloudWatch for monitoring

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         AWS Account                          │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                      VPC                                │ │
│  │                                                         │ │
│  │  ┌──────────────┐        ┌──────────────┐             │ │
│  │  │ Public Subnet│        │Private Subnet│             │ │
│  │  │              │        │              │             │ │
│  │  │  ┌────────┐  │        │  ┌────────┐  │             │ │
│  │  │  │  ALB   │  │        │  │Woodpkr │  │             │ │
│  │  │  │        │──┼────────┼─▶│ Server │  │             │ │
│  │  │  └────────┘  │        │  │Fargate │  │             │ │
│  │  │              │        │  └────┬───┘  │             │ │
│  │  └──────────────┘        │       │      │             │ │
│  │                          │       │      │             │ │
│  │  ┌──────────────┐        │  ┌────▼───┐  │             │ │
│  │  │ Public Subnet│        │  │   RDS  │  │             │ │
│  │  │   (Agents)   │        │  │PostgreS│  │             │ │
│  │  │  ┌────────┐  │        │  └────────┘  │             │ │
│  │  │  │Woodpkr │  │        │              │             │ │
│  │  │  │ Agents │◀─┼────────┼──────────────┘             │ │
│  │  │  │EC2/ECS │  │        │                            │ │
│  │  │  └────────┘  │        │                            │ │
│  │  └──────────────┘        └────────────────────────────┘ │
│  │                                                         │ │
│  └─────────────────────────────────────────────────────────┘ │
│                                                              │
│  ┌─────────────┐        ┌──────────────┐                    │
│  │ CloudWatch  │        │   Secrets    │                    │
│  │  Logs/      │        │   Manager    │                    │
│  │  Metrics    │        │              │                    │
│  └─────────────┘        └──────────────┘                    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## Components

### Woodpecker Server (Fargate)

- **Purpose**: Central control plane for Woodpecker CI
- **Deployment**: AWS Fargate (ECS) for serverless container management
- **Responsibilities**:
  - Web UI and API
  - Pipeline scheduling and coordination
  - Repository webhook handling
  - Agent management

**Why Fargate?**
- No server management overhead
- Automatic scaling
- Pay only for compute used
- Simplified operations

### Woodpecker Agents (EC2/ECS)

- **Purpose**: Execute CI/CD pipeline jobs
- **Deployment**: EC2 instances or ECS tasks
- **Responsibilities**:
  - Pull and execute pipeline steps
  - Build Docker images
  - Run tests and deployment tasks

**Why EC2/ECS?**
- More control over compute resources
- Better Docker-in-Docker support
- Cost-effective for consistent workloads
- Can scale based on queue depth

### Database (Amazon RDS)

- **Purpose**: Persistent storage for Woodpecker state
- **Engine**: PostgreSQL
- **Configuration**:
  - Single-AZ deployment (PoC only)
  - Automated backups enabled
  - Stoppable for cost savings during idle periods

**Why RDS over Aurora?**
- Lower cost for small workloads
- Simpler operational model
- Can be stopped when not in use
- Sufficient performance for PoC

### Networking

**VPC Architecture**:
- Public subnets for internet-facing resources (ALB, NAT Gateway)
- Private subnets for application components (Fargate, RDS)
- Multiple availability zones for high availability

**Security Groups**:
- Restrictive ingress rules
- Allow only necessary communication between components
- ALB acts as single entry point

### Observability

**CloudWatch Integration**:
- Container logs from Fargate/ECS
- RDS performance metrics
- Custom application metrics
- Alarms for critical issues

## Data Flow

1. **Webhook Reception**: GitHub/GitLab sends webhook to Woodpecker Server (via ALB)
2. **Pipeline Scheduling**: Server analyzes `.woodpecker.yml` and schedules pipeline
3. **Agent Assignment**: Server assigns jobs to available agents
4. **Job Execution**: Agents execute pipeline steps (clone, build, test, deploy)
5. **Result Reporting**: Agents report status back to server
6. **State Persistence**: Server stores pipeline state in RDS

## Security Considerations

- **Network Isolation**: Private subnets for sensitive components
- **IAM Roles**: Principle of least privilege for all services
- **Secrets Management**: AWS Secrets Manager for sensitive data
- **Encryption**: TLS for data in transit, encryption at rest for RDS
- **Security Groups**: Restrictive firewall rules

## Scalability

- **Horizontal Scaling**: Add more agent instances as workload grows
- **Vertical Scaling**: Increase Fargate task size if needed
- **Database Scaling**: Can upgrade RDS instance class
- **Future**: Consider Aurora Serverless for database autoscaling

## Cost Optimization

- **Stop RDS**: When not actively developing
- **Right-sizing**: Start with smaller instance types, scale as needed
- **Spot Instances**: Consider for agent workloads (not implemented in PoC)
- **Monitoring**: Use CloudWatch to identify optimization opportunities

## Limitations (PoC)

This is a proof of concept with some limitations:

- Single-AZ deployment (not highly available)
- Minimal redundancy
- Basic security configuration
- No disaster recovery setup
- No CDN or caching layer

For production use, additional hardening and redundancy would be required.

## Future Enhancements

Potential improvements beyond the PoC scope:

- Multi-AZ deployment for high availability
- Auto-scaling for agents based on queue depth
- Integration with AWS CodeArtifact for dependency caching
- Enhanced monitoring and alerting
- GitOps-based deployment workflow
- Cost allocation tags and detailed billing analysis

## References

- [Woodpecker CI Architecture](https://woodpecker-ci.org/docs/administration/architecture)
- [AWS ECS Best Practices](https://docs.aws.amazon.com/AmazonECS/latest/bestpracticesguide/intro.html)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## Architecture Decision Records

Detailed architectural decisions are documented separately:

- ADR-0001: Use Fargate for Woodpecker Server (coming in issue #4)
- ADR-0002: Hybrid Agent Architecture (coming in issue #4)
- ADR-0003: RDS over Aurora (coming in issue #4)
