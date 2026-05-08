# Create RDS instance
resource "huaweicloud_rds_instance" "this" {
  name              = var.name
  flavor            = var.flavor
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  security_group_id = var.security_group_id

  availability_zone = ["ap-southeast-3a"]

  volume {
    size = var.volume_size
    type = var.volume_type
  }

  db {
    password = var.db_password
    type     = var.engine
    version  = var.engine_version
  }

  backup_strategy {
    start_time = var.backup_strategy.start_time
    keep_days  = var.backup_strategy.keep_days
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [
      db[0].password
    ]
  }
}
