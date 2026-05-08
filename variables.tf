variable "project_name" {
  description = "Project name"
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must only contain lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "region" {
  description = "Huawei Cloud region"
  type        = string
  default     = "ap-southeast-3"
}

variable "access_key" {
  description = "Huawei Cloud Access Key"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Huawei Cloud Secret Key"
  type        = string
  sensitive   = true
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["ap-southeast-3a", "ap-southeast-3b"]
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Terraform = "true"
  }
}

# Network variables
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "192.168.0.0/16"
}

variable "subnet_cidrs" {
  description = "CIDR blocks for subnets"
  type        = list(string)
  default     = ["192.168.1.0/24", "192.168.2.0/24"]
}

# RDS variables
variable "rds_engine" {
  description = "Database engine type (MySQL, PostgreSQL, SQLServer)"
  type        = string
  default     = "MySQL"
  validation {
    condition     = contains(["MySQL", "PostgreSQL", "SQLServer"], var.rds_engine)
    error_message = "Engine must be one of: MySQL, PostgreSQL, SQLServer."
  }
}

variable "rds_engine_version" {
  description = "Database engine version"
  type        = string
  default     = "8.0"
}

variable "rds_flavor" {
  description = "RDS instance flavor"
  type        = string
  default     = "rds.mysql.n1.large.2"
}

variable "rds_port" {
  description = "Database port"
  type        = number
  default     = 3306
}

variable "volume_size" {
  description = "Volume size in GB"
  type        = number
  default     = 100
}

variable "volume_type" {
  description = "Volume type (CLOUDSSD, ULTRAHIGH, LOCALSSD)"
  type        = string
  default     = "CLOUDSSD"
}

variable "ha_replication_mode" {
  description = "Replication mode for HA (semisync, async)"
  type        = string
  default     = "semisync"
}

variable "db_username" {
  description = "Database administrator username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}

variable "backup_strategy" {
  description = "Backup strategy configuration"
  type = object({
    start_time = string
    keep_days  = number
  })
  default = {
    start_time = "00:00-01:00"
    keep_days  = 7
  }
}

variable "fixed_ips" {
  description = "Fixed IP addresses for the RDS instance"
  type = list(object({
    subnet_id  = string
    ip_address = string
  }))
  default = []
}

# Security group variables
variable "ingress_rules" {
  description = "Ingress security group rules"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = [
    {
      description = "MySQL access from specific IP"
      from_port   = 3306
      to_port     = 3306
      protocol    = "tcp"
      cidr_blocks = ["192.168.0.100/32"]
    }
  ]
}

variable "egress_rules" {
  description = "Egress security group rules"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = [
    {
      description = "Allow all outbound traffic"
      from_port   = 0
      to_port     = 0
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
