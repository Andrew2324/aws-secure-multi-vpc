variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  type    = string
  default = "portfolio"
}

variable "project" {
  type    = string
  default = "aws-secure-multi-vpc"
}

variable "environment" {
  type    = string
  default = "lab"
}

variable "owner" {
  type    = string
  default = "Andrew"
}

variable "name" {
  type    = string
  default = "secure-multi-vpc"
}

variable "hub_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "app_cidr" {
  type    = string
  default = "10.10.0.0/16"
}

variable "data_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "az_count" {
  type    = number
  default = 2
}

# Cost controls
variable "enable_flow_logs" {
  type    = bool
  default = true
}

variable "flow_logs_retention_days" {
  type    = number
  default = 3
}

