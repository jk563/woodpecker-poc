output "vpc_id" {
  description = "ID of the VPC"
  value       = ""
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = []
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = []
}

output "security_group_ids" {
  description = "Map of security group IDs"
  value       = {}
}
