################################
# ELASTIC IPS FOR NAT GATEWAYS
################################
resource "aws_eip" "nat1_eip" {
  depends_on = [aws_internet_gateway.infra_ig]

  tags = {
    Name = "infra-nat1-eip-254-hadeed"
  }
}

resource "aws_eip" "nat2_eip" {
  depends_on = [aws_internet_gateway.infra_ig]

  tags = {
    Name = "infra-nat2-eip-254-hadeed"
  }
}

################################
# NAT GATEWAYS
################################
resource "aws_nat_gateway" "nat1" {
  allocation_id = aws_eip.nat1_eip.id
  subnet_id     = aws_subnet.web_tier_1a.id

  tags = {
    Name = "infra-nat1-254-hadeed"
  }
}

resource "aws_nat_gateway" "nat2" {
  allocation_id = aws_eip.nat2_eip.id
  subnet_id     = aws_subnet.web_tier_1b.id

  tags = {
    Name = "infra-nat2-254-hadeed"
  }
}

################################
# PRIVATE ROUTE TABLE FOR APP-TIER SUBNET 1A
################################
resource "aws_route_table" "nat1_route" {
  vpc_id = aws_vpc.infra_vpc.id

  tags = {
    Name = "infra-nat1route-254-hadeed"
  }
}

resource "aws_route" "nat1_default" {
  route_table_id         = aws_route_table.nat1_route.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat1.id
}

resource "aws_route_table_association" "app_tier_1a_assoc_nat" {
  subnet_id      = aws_subnet.app_tier_1a.id
  route_table_id = aws_route_table.nat1_route.id
}

################################
# PRIVATE ROUTE TABLE FOR APP-TIER SUBNET 1B
################################
resource "aws_route_table" "nat2_route" {
  vpc_id = aws_vpc.infra_vpc.id

  tags = {
    Name = "infra-nat2route-254-hadeed"
  }
}

resource "aws_route" "nat2_default" {
  route_table_id         = aws_route_table.nat2_route.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat2.id
}

resource "aws_route_table_association" "app_tier_1b_assoc_nat" {
  subnet_id      = aws_subnet.app_tier_1b.id
  route_table_id = aws_route_table.nat2_route.id
}
