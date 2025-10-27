variable "project_name" {
  description = "Project name for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where ECS resources will be deployed"
  type        = string
  default     = ""
}

variable "subnet_ids" {
  description = "List of subnet IDs for ECS services"
  type        = list(string)
  default     = []
}

variable "security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
  default     = []
}

variable "woodpecker_image" {
  description = "Docker image for Woodpecker CI"
  type        = string
  default     = "woodpeckerci/woodpecker-server:latest"
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
