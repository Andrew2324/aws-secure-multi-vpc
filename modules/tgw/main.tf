resource "aws_ec2_transit_gateway" "this" {
  description = var.name

  tags = {
    Name = var.name
  }
}

resource "aws_ec2_transit_gateway_route_table" "hub" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  tags = { Name = "${var.name}-rt-hub" }
}

resource "aws_ec2_transit_gateway_route_table" "app" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  tags = { Name = "${var.name}-rt-app" }
}

resource "aws_ec2_transit_gateway_route_table" "data" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  tags = { Name = "${var.name}-rt-data" }
}
