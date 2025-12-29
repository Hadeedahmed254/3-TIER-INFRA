################################
# VPC
################################
resource "aws_vpc" "infra_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "infra-vpc-254-hadeed"
  }
}

################################
# Internet Gateway
################################
resource "aws_internet_gateway" "infra_ig" {
  vpc_id = aws_vpc.infra_vpc.id

  tags = {
    Name = "infra-ig-254-hadeed"
  }
}

################################
# Route Table
################################
resource "aws_route_table" "web_route" {
  vpc_id = aws_vpc.infra_vpc.id

  tags = {
    Name = "infra-webroute-254-hadeed"
  }
}

################################
# Default Route via Internet Gateway
################################
resource "aws_route" "web_internet_route" {
  route_table_id         = aws_route_table.web_route.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.infra_ig.id
}

################################
# Subnet Associations (WEB-TIER SUBNETS)
################################
resource "aws_route_table_association" "web_tier_1a_assoc" {
  subnet_id      = aws_subnet.web_tier_1a.id  # WEB-TIER SUBNET in us-east-1a
  route_table_id = aws_route_table.web_route.id
}

resource "aws_route_table_association" "web_tier_1b_assoc" {
  subnet_id      = aws_subnet.web_tier_1b.id  # WEB-TIER SUBNET in us-east-1b
  route_table_id = aws_route_table.web_route.id
}
