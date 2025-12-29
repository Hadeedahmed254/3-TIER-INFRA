# RDS SUBNET GROUP
################################
resource "aws_db_subnet_group" "infra_rds_subnet_group" {
  name        = "infra-rdssubnet-254-hadeed"
  description = "my-rds-subnett"

  subnet_ids = [
    aws_subnet.db_tier_1a.id,
    aws_subnet.db_tier_1b.id
  ]

  tags = {
    Name = "infra-rdssubnet-254-hadeed"
  }
}

################################
# SIMPLE RDS INSTANCE (Free Tier)
################################
resource "aws_db_instance" "my_rds" {
  identifier             = "my-rds"
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = "Steyn123!"
  db_subnet_group_name   = aws_db_subnet_group.infra_rds_subnet_group.name
  vpc_security_group_ids = [aws_security_group.infra_db_sg.id]
  publicly_accessible    = false
  skip_final_snapshot    = true
  deletion_protection    = false

  tags = {
    Name = "my-rds"
  }

  # Provisioner to create database/table
  provisioner "local-exec" {
    command = <<EOT
      mysql -h ${self.address} -u ${self.username} -p${self.password} -e "
        CREATE DATABASE IF NOT EXISTS myappdb;
        USE myappdb;
        CREATE TABLE IF NOT EXISTS transactions (
          id INT AUTO_INCREMENT PRIMARY KEY,
          amount DECIMAL(10,2) NOT NULL,
          description VARCHAR(255) NOT NULL,
          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
      "
    EOT
  }
}
