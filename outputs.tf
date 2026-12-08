output "vpc_id" {
  description = "ID of the VPC."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets (web tier)."
  value       = module.network.public_subnet_ids
}

output "private_app_subnet_ids" {
  description = "IDs of the private app subnets (app tier)."
  value       = module.network.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  description = "IDs of the private database subnets (data tier)."
  value       = module.network.private_db_subnet_ids
}

output "web_sg_id" {
  description = "ID of the web security group."
  value       = module.security.web_sg_id
}

output "app_sg_id" {
  description = "ID of the app security group."
  value       = module.security.app_sg_id
}

output "db_sg_id" {
  description = "ID of the database security group."
  value       = module.security.db_sg_id
}

output "bucket_name" {
  description = "Name of the S3 bucket."
  value       = module.storage.bucket_name
}

output "bucket_arn" {
  description = "ARN of the S3 bucket."
  value       = module.storage.bucket_arn
}

output "web_server_public_ip" {
  description = "Public IP of the web server."
  value       = module.compute.web_server_public_ip
}

output "app_server_private_ips" {
  description = "Private IPs of the app servers."
  value       = module.compute.app_server_private_ips
}

output "db_server_private_ip" {
  description = "Private IP of the database server."
  value       = module.compute.db_server_private_ip
}