variable "name" {
  description = "Name of the RDS instance"
  type        = string
}

variable "flavor" {
  description = "Flavor of the RDS instance"
  type        = string
}

variable "engine" {
  description = "Database engine (MySQL, PostgreSQL, SQLServer)"
  type        = string
}

variable "engine_version" {
  description = "Database engine version"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the RDS instance"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
}

variable "security_group_id" {
  description = "ID of the security group"
  type        = string
}

variable "volume_size" {
  description = "Volume size in GB"
  type        = number
}

variable "volume_type" {
  description = "Volume type (CLOUDSSD, ULTRAHIGH, LOCALSSD)"
  type        = string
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

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
