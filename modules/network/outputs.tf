output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "azs" {
  description = "Availability zones in use"
  value       = local.azs
}

output "public_subnet_ids" {
  description = "Public subnet IDs (load balancers)"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "Private subnet IDs (EKS nodes/pods)"
  value       = module.vpc.private_subnets
}

output "database_subnet_ids" {
  description = "Database subnet IDs (RDS)"
  value       = module.vpc.database_subnets
}

output "database_subnet_group_name" {
  description = "DB subnet group for RDS"
  value       = module.vpc.database_subnet_group_name
}
output "vpc_cidr_block" {
  description = "IP range of the VPC"
  value       = module.vpc.vpc_cidr_block
}
