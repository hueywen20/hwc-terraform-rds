# Create security group
resource "huaweicloud_networking_secgroup" "this" {
  name        = var.name
  description = var.description
}

# Create ingress rules
resource "huaweicloud_networking_secgroup_rule" "ingress" {
  count = length(var.ingress_rules)

  security_group_id = huaweicloud_networking_secgroup.this.id
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = var.ingress_rules[count.index].protocol
  port_range_min    = var.ingress_rules[count.index].from_port
  port_range_max    = var.ingress_rules[count.index].to_port
  remote_ip_prefix  = var.ingress_rules[count.index].cidr_blocks[0]
  description       = var.ingress_rules[count.index].description
}

# Create egress rules
resource "huaweicloud_networking_secgroup_rule" "egress" {
  count = length(var.egress_rules)

  security_group_id = huaweicloud_networking_secgroup.this.id
  direction         = "egress"
  ethertype         = "IPv4"
  protocol          = var.egress_rules[count.index].protocol
  port_range_min    = var.egress_rules[count.index].from_port
  port_range_max    = var.egress_rules[count.index].to_port
  remote_ip_prefix  = var.egress_rules[count.index].cidr_blocks[0]
  description       = var.egress_rules[count.index].description
}
