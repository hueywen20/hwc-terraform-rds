# Create VPC
resource "huaweicloud_vpc" "this" {
  name = var.vpc_name
  cidr = var.vpc_cidr

  tags = var.tags
}

# Create subnets
resource "huaweicloud_vpc_subnet" "this" {
  count = length(var.subnet_cidrs)

  vpc_id      = huaweicloud_vpc.this.id
  name        = "${var.vpc_name}-subnet-${count.index}"
  cidr        = var.subnet_cidrs[count.index]
  gateway_ip  = cidrhost(var.subnet_cidrs[count.index], 1)
  primary_dns = "8.8.8.8"
  secondary_dns = "8.8.4.4"

  availability_zone = var.availability_zones[count.index % length(var.availability_zones)]

  tags = var.tags
}
