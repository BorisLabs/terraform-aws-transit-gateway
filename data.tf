data "aws_caller_identity" "this" {
}

data "aws_vpc" "default" {
  default = var.vpc_id == "" ? true : false
  id      = var.vpc_id
}

data "aws_subnets" "subnets" {
  count = var.vpc_id == "" ? 1 : 0

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ec2_transit_gateway" "attach_target" {
  count = var.attach_to_vpc && !var.create_tgw ? 1 : 0

  id = var.tgw_id
}
