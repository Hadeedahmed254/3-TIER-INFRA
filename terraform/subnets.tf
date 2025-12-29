################################
# WEB-TIER SUBNETS (Public)
################################
resource "aws_subnet" "web_tier_1a" {
  vpc_id                  = aws_vpc.infra_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "WEB-TIER-SUBNET-1A"
  }
}

resource "aws_subnet" "web_tier_1b" {
  vpc_id                  = aws_vpc.infra_vpc.id
  cidr_block              = "10.0.4.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "WEB-TIER-SUBNET-1B"
  }
}

################################
# APP-TIER SUBNETS (Private)
################################
resource "aws_subnet" "app_tier_1a" {
  vpc_id            = aws_vpc.infra_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "APP-TIER-SUBNET-1A"
  }
}

resource "aws_subnet" "app_tier_1b" {
  vpc_id            = aws_vpc.infra_vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "APP-TIER-SUBNET-1B"
  }
}

################################
# DB-TIER SUBNETS (Private)
################################
resource "aws_subnet" "db_tier_1a" {
  vpc_id            = aws_vpc.infra_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "DB-TIER-SUBNET-1A"
  }
}

resource "aws_subnet" "db_tier_1b" {
  vpc_id            = aws_vpc.infra_vpc.id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "DB-TIER-SUBNET-1B"
  }
}
