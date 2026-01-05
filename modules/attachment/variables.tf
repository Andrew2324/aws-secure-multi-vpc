variable "name" { type = string }

variable "tgw_id" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }

# which TGW route table this attachment should be associated with
variable "associate_rt_id" { type = string }

# which TGW route tables should learn this attachment routes (propagation)
variable "propagate_to_rt_ids" { type = list(string) }
