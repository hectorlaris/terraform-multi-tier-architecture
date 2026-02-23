data "aws_availability_zones" "available" {
  state = "available"
}

#########
# VPC
#########
resource "aws_vpc" "lab" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  instance_tenancy     = "default"

  tags = {
    Name = "LabVPC"
  }
}

#########
# Internet Gateway
#########
resource "aws_internet_gateway" "lab" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "LabInternetGateway"
  }
}

#########
# Route Tables
#########
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "PublicRouteTable"
  }
}

resource "aws_route_table" "private_az1" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "PrivateRouteTableAZ1"
  }
}

resource "aws_route_table" "private_az2" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "PrivateRouteTableAZ2"
  }
}

#########
# Routes
#########
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.lab.id
}

resource "aws_route" "private_route_az1" {
  route_table_id         = aws_route_table.private_az1.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_az1.id
}

resource "aws_route" "private_route_az2" {
  route_table_id         = aws_route_table.private_az2.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_az2.id
}
