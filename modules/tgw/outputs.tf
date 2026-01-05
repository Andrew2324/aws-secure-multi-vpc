output "tgw_id" { value = aws_ec2_transit_gateway.this.id }

output "rt_hub_id"  { value = aws_ec2_transit_gateway_route_table.hub.id }
output "rt_app_id"  { value = aws_ec2_transit_gateway_route_table.app.id }
output "rt_data_id" { value = aws_ec2_transit_gateway_route_table.data.id }
