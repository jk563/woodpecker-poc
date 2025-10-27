# POC Environment Configuration
# Customize these values as needed for your environment

project_name = "woodpecker-poc"
environment  = "poc"
aws_region   = "eu-west-2"

# Network Configuration
vpc_cidr           = "10.0.0.0/16"
availability_zones = ["eu-west-2a", "eu-west-2b"]

# Database Configuration
db_instance_class    = "db.t3.micro"
db_allocated_storage = 20

# Woodpecker Configuration
woodpecker_image = "woodpeckerci/woodpecker-server:latest"

# Observability Configuration
log_retention_days = 30
# alarm_email = "your-email@example.com"  # Uncomment and set your email

# Additional Tags
tags = {
  Owner       = "DevOps"
  CostCenter  = "Engineering"
  Terraform   = "true"
}
