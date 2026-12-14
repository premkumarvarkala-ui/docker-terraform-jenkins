
# Fetch existing EC2 instance

data "aws_instance" "existing" {
  instance_id = var.instance_id
}

# Fetch existing subnet using instance subnet ID

data "aws_subnet" "existing" {
  id = data.aws_instance.existing.subnet_id
}

# Fetch VPC using subnet VPC ID

data "aws_vpc" "existing" {
  id = data.aws_subnet.existing.vpc_id
}

# Fetch existing security groups

data "aws_security_group" "existing" {
  for_each = toset(
    data.aws_instance.existing.vpc_security_group_ids
  )

  id = each.value
}
