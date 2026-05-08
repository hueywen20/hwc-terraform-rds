output "rds_instance_id" {
  description = "ID of the RDS instance"
  value       = huaweicloud_rds_instance.this.id
}

output "rds_instance_endpoint" {
  description = "Connection endpoint of the RDS instance"
  value       = huaweicloud_rds_instance.this.private_ips[0]
}
