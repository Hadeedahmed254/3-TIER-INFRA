################################
# 9. LOAD BALANCER SECURITY GROUP
################################
resource "aws_security_group" "infra_load_sg" {
  name        = "infra-load-254-hadeed"
  description = "Load balancer security group"
  vpc_id      = aws_vpc.infra_vpc.id

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-load-254-hadeed"
  }
}

################################
# 10. WEB TIER SECURITY GROUP
################################
/*
resource "aws_security_group" "infra_web_sg" {
  name        = "infra-web-254-hadeed"
  description = "Web tier security group"
  vpc_id      = aws_vpc.infra_vpc.id

  ingress {
    description     = "HTTP from Load Balancer"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.infra_load_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-web-254-hadeed"
  }
}

*/

resource "aws_security_group" "infra_web_sg" {
  name        = "infra-web-254-hadeed"
  description = "Web tier security group"
  vpc_id      = aws_vpc.infra_vpc.id

  # Inbound from Load Balancer (HTTP)
  ingress {
    description     = "HTTP from Load Balancer"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.infra_load_sg.id]
  }

  # Inbound from anywhere (HTTP)
  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-web-254-hadeed"
  }
}



################################
# 11. INTERNET LB SECURITY GROUP
################################
resource "aws_security_group" "infra_internetlb_sg" {
  name        = "infra-internetlb-254-hadeed"
  description = "Internet LB security group"
  vpc_id      = aws_vpc.infra_vpc.id

  ingress {
    description     = "HTTP from Web tier"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.infra_web_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-internetlb-254-hadeed"
  }
}

################################
# 12. APP TIER SECURITY GROUP
################################
resource "aws_security_group" "infra_app_sg" {
  name        = "infra-app-254-hadeed"
  description = "App tier security group"
  vpc_id      = aws_vpc.infra_vpc.id

  ingress {
    description     = "App traffic from Internet LB"
    from_port       = 4000
    to_port         = 4000
    protocol        = "tcp"
    security_groups = [aws_security_group.infra_internetlb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-app-254-hadeed"
  }
}

################################
# 13. DB TIER SECURITY GROUP
################################
# 13. DB-TIER SECURITY GROUP
################################
resource "aws_security_group" "infra_db_sg" {
  name        = "infra-db-254-hadeed"
  description = "DB tier security group"
  vpc_id      = aws_vpc.infra_vpc.id

  # Allow MySQL urora traffic from App-tier instances
  ingress {
    description     = "MySQL"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.infra_app_sg.id]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "infra-db-254-hadeed"
  }
}