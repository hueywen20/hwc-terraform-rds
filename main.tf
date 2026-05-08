# VPC Module
module "vpc" {
  source = "./modules/vpc"

  vpc_name   = "${var.project_name}-${var.environment}-vpc"
  vpc_cidr   = var.vpc_cidr
  subnet_cidrs = var.subnet_cidrs
  availability_zones = var.availability_zones

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-vpc"
    }
  )
}

# Security Group Module
module "security_group" {
  source = "./modules/security_group"

  name        = "${var.project_name}-${var.environment}-sg"
  description = "Security group for RDS instance"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-sg"
    }
  )
}

# RDS Module
module "rds" {
  source = "./modules/rds"

  name              = "${var.project_name}-${var.environment}-rds"
  flavor            = var.rds_flavor
  engine            = var.rds_engine
  engine_version    = var.rds_engine_version
  availability_zone = var.availability_zones[0]

  vpc_id            = module.vpc.vpc_id
  subnet_id         = module.vpc.subnet_ids[0]
  security_group_id = module.security_group.security_group_id

  volume_size = var.volume_size
  volume_type = var.volume_type

  db_password = var.db_password

  backup_strategy = var.backup_strategy

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-rds"
    }
  )
}
