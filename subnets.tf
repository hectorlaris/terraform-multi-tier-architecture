#########
# Public Subnets
#########
resource "aws_subnet" "public_az1" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.public_subnet_1_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "PublicSubnet1"
  }
}

resource "aws_subnet" "public_az2" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "PublicSubnet2"
  }
}

#########
# App Subnets
#########
resource "aws_subnet" "app_az1" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.app_subnet_1_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "AppSubnet1"
  }
}

resource "aws_subnet" "app_az2" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.app_subnet_2_cidr
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "AppSubnet2"
  }
}

#########
# Database Subnets
#########
resource "aws_subnet" "database_az1" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.database_subnet_1_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "DatabaseSubnet1"
  }
}

resource "aws_subnet" "database_az2" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.database_subnet_2_cidr
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "DatabaseSubnet2"
  }
}

#########
# Subnet Route Table Associations
#########
resource "aws_route_table_association" "public_az1" {
  subnet_id      = aws_subnet.public_az1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_az2" {
  subnet_id      = aws_subnet.public_az2.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "app_az1" {
  subnet_id      = aws_subnet.app_az1.id
  route_table_id = aws_route_table.private_az1.id
}

resource "aws_route_table_association" "app_az2" {
  subnet_id      = aws_subnet.app_az2.id
  route_table_id = aws_route_table.private_az2.id
}

resource "aws_route_table_association" "database_az1" {
  subnet_id      = aws_subnet.database_az1.id
  route_table_id = aws_route_table.private_az1.id
}

resource "aws_route_table_association" "database_az2" {
  subnet_id      = aws_subnet.database_az2.id
  route_table_id = aws_route_table.private_az2.id
}
