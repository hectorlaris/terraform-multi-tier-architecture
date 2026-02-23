#########
# Elastic IP Addresses for NAT Gateways
#########
resource "aws_eip" "nat_az1" {
  domain = "vpc"

  tags = {
    Name = "ElasticIPAddress1"
  }

  depends_on = [aws_internet_gateway.lab]
}

resource "aws_eip" "nat_az2" {
  domain = "vpc"

  tags = {
    Name = "ElasticIPAddress2"
  }

  depends_on = [aws_internet_gateway.lab]
}

#########
# NAT Gateways
#########
resource "aws_nat_gateway" "nat_az1" {
  allocation_id = aws_eip.nat_az1.id
  subnet_id     = aws_subnet.public_az1.id

  tags = {
    Name = "NATGateway1"
  }

  depends_on = [aws_internet_gateway.lab]
}

resource "aws_nat_gateway" "nat_az2" {
  allocation_id = aws_eip.nat_az2.id
  subnet_id     = aws_subnet.public_az2.id

  tags = {
    Name = "NATGateway2"
  }

  depends_on = [aws_internet_gateway.lab]
}
