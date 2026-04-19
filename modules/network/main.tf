locals {
  public_subnets = flatten([
    for vpc in var.vpcs : [
      for idx, cidr in vpc.public_subnet_cidrs : {
        vpc_name = vpc.name
        cidr      = cidr
        index     = idx
      }
    ]
  ])

  private_subnets = flatten([
    for vpc in var.vpcs : [
      for idx, cidr in vpc.private_subnet_cidrs : {
        vpc_name = vpc.name
        cidr      = cidr
        index     = idx
      }
    ]
  ])

  vpc_name_by_id = { for name, vpc in aws_vpc.vpc : vpc.id => name }
}

resource "aws_vpc" "vpc" {
  for_each = { for vpc in var.vpcs : vpc.name => vpc }

  cidr_block           = each.value.cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = merge(var.common_tags, {
    Name = each.value.name
  })
}

resource "aws_subnet" "public" {
  for_each = { for subnet in local.public_subnets : "${subnet.vpc_name}-${subnet.index}" => subnet }

  vpc_id            = aws_vpc.vpc[each.value.vpc_name].id
  cidr_block        = each.value.cidr
  availability_zone = element(data.aws_availability_zones.available.names, each.value.index)
  map_public_ip_on_launch = true
  tags = merge(var.common_tags, {
    Name = "${each.value.vpc_name}-public-${each.value.index + 1}"
    Tier = "public"
  })
}

resource "aws_subnet" "private" {
  for_each = { for subnet in local.private_subnets : "${subnet.vpc_name}-${subnet.index}" => subnet }

  vpc_id            = aws_vpc.vpc[each.value.vpc_name].id
  cidr_block        = each.value.cidr
  availability_zone = element(data.aws_availability_zones.available.names, each.value.index)
  tags = merge(var.common_tags, {
    Name = "${each.value.vpc_name}-private-${each.value.index + 1}"
    Tier = "private"
  })
}

resource "aws_internet_gateway" "igw" {
  for_each = aws_vpc.vpc

  vpc_id = each.value.id
  tags = merge(var.common_tags, {
    Name = "${each.key}-igw"
  })
}

resource "aws_eip" "nat" {
  for_each = aws_vpc.vpc

  vpc = true
  tags = merge(var.common_tags, {
    Name = "${each.key}-nat-eip"
  })
}

resource "aws_nat_gateway" "nat" {
  for_each = aws_vpc.vpc

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = element([for subnet in aws_subnet.public : subnet.id if subnet.vpc_id == each.value.id], 0)

  tags = merge(var.common_tags, {
    Name = "${each.key}-nat-gateway"
  })
}

resource "aws_route_table" "public" {
  for_each = aws_vpc.vpc

  vpc_id = each.value.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw[each.key].id
  }

  tags = merge(var.common_tags, {
    Name = "${each.key}-public-rt"
  })
}

resource "aws_route_table" "private" {
  for_each = aws_vpc.vpc

  vpc_id = each.value.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat[each.key].id
  }

  tags = merge(var.common_tags, {
    Name = "${each.key}-private-rt"
  })
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public[local.vpc_name_by_id[each.value.vpc_id]].id
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[local.vpc_name_by_id[each.value.vpc_id]].id
}

data "aws_availability_zones" "available" {
  state = "available"
}
