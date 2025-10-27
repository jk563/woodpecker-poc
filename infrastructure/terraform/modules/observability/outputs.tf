output "log_group_names" {
  description = "Map of log group names"
  value       = {}
}

output "dashboard_url" {
  description = "URL of the CloudWatch dashboard"
  value       = ""
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic for alerts"
  value       = ""
}
