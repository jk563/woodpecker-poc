# Main configuration for POC environment
# This will orchestrate all modules to create the complete Woodpecker CI infrastructure

# Note: Module implementations are placeholders and will be completed in subsequent issues

# module "networking" {
#   source = "../../modules/networking"
#
#   project_name       = var.project_name
#   environment        = var.environment
#   vpc_cidr           = var.vpc_cidr
#   availability_zones = var.availability_zones
#   tags               = var.tags
# }

# module "database" {
#   source = "../../modules/database"
#
#   project_name      = var.project_name
#   environment       = var.environment
#   vpc_id            = module.networking.vpc_id
#   subnet_ids        = module.networking.private_subnet_ids
#   instance_class    = var.db_instance_class
#   allocated_storage = var.db_allocated_storage
#   tags              = var.tags
# }

# module "ecs" {
#   source = "../../modules/ecs"
#
#   project_name       = var.project_name
#   environment        = var.environment
#   vpc_id             = module.networking.vpc_id
#   subnet_ids         = module.networking.private_subnet_ids
#   security_group_ids = [module.networking.security_group_ids["ecs"]]
#   woodpecker_image   = var.woodpecker_image
#   tags               = var.tags
# }

# module "observability" {
#   source = "../../modules/observability"
#
#   project_name       = var.project_name
#   environment        = var.environment
#   log_retention_days = var.log_retention_days
#   alarm_email        = var.alarm_email
#   tags               = var.tags
# }
