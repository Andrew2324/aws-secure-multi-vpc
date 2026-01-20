resource "aws_ec2_transit_gateway_vpc_attachment" "this" {
  transit_gateway_id = var.tgw_id
  vpc_id             = var.vpc_id
  subnet_ids         = var.subnet_ids

  dns_support = "enable"

  tags = {
    Name = var.name
  }
}

resource "aws_ec2_transit_gateway_route_table_association" "assoc" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.this.id
  transit_gateway_route_table_id = var.associate_rt_id
}

locals {
  # Use static keys so Terraform can plan even if IDs are unknown until apply
  propagate_map = {
    for idx, rt_id in var.propagate_to_rt_ids :
    tostring(idx) => rt_id
  }
}

resource "aws_ec2_transit_gateway_route_table_propagation" "prop" {
  for_each = local.propagate_map

  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.this.id
  transit_gateway_route_table_id = each.value
}

