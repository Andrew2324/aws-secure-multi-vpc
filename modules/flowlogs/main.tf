resource "aws_cloudwatch_log_group" "this" {
  name              = "/vpc/flowlogs/${var.name}"
  retention_in_days = var.retention_days
}

resource "aws_iam_role" "flowlogs" {
  name = "${var.name}-flowlogs-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "vpc-flow-logs.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "flowlogs" {
  name = "${var.name}-flowlogs-policy"
  role = aws_iam_role.flowlogs.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["logs:CreateLogStream","logs:PutLogEvents","logs:DescribeLogGroups","logs:DescribeLogStreams"]
      Resource = "*"
    }]
  })
}

resource "aws_flow_log" "this" {
  log_destination      = aws_cloudwatch_log_group.this.arn
  log_destination_type = "cloud-watch-logs"
  traffic_type         = "ALL"

  vpc_id = var.vpc_id

  iam_role_arn = aws_iam_role.flowlogs.arn
}
