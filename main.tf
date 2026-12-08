locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = merge(
    var.tags,
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

module "network" {
  source = "./modules/network"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  azs                = var.azs
  enable_nat_gateway = var.enable_nat_gateway
}

module "security" {
  source = "./modules/security"

  name_prefix       = local.name_prefix
  vpc_id            = module.network.vpc_id
  web_ingress_cidrs = var.web_ingress_cidrs
}

module "storage" {
  source = "./modules/storage"

  bucket_name   = var.bucket_name
  force_destroy = true
}

module "compute" {
  source = "./modules/compute"

  name_prefix        = local.name_prefix
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  app_instance_count = var.app_instance_count
  public_subnet_id   = module.network.public_subnet_ids[0]
  app_subnet_ids     = module.network.private_app_subnet_ids
  db_subnet_id       = module.network.private_db_subnet_ids[0]
  web_sg_id          = module.security.web_sg_id
  app_sg_id          = module.security.app_sg_id
  db_sg_id           = module.security.db_sg_id
  s3_bucket_arn      = module.storage.bucket_arn
}