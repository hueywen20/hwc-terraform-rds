output "vpc_id" {
  description = "ID of the VPC"
  value       = huaweicloud_vpc.this.id
}

output "subnet_ids" {
  description = "IDs of the subnets"
  value       = huaweicloud_vpc_subnet.this[*].id
}
