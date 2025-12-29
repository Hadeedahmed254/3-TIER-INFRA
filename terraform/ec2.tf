resource "aws_instance" "infra_ec2_app" {
  ami                         = "ami-068c0051b15cdb816" # Amazon Linux
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.app_tier_1a.id
  vpc_security_group_ids      = [aws_security_group.infra_app_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.infra_role_profile.name
  associate_public_ip_address = false
  key_name                    = null
/*
  user_data = <<-EOF
              #!/bin/bash
              set -e

              # ===== Switch to ec2-user =====
              sudo -iu ec2-user bash <<'INNER_EOF'

              # ===== Copy app-tier from S3 =====
              rm -rf ~/app-tier
              aws s3 cp s3://infra-bucket-254-hadeed/app-tier/ ~/app-tier --recursive
              sudo chown -R ec2-user:ec2-user ~/app-tier
              sudo chmod -R 755 ~/app-tier

              # ===== Install Node.js via NVM =====
              curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
              source ~/.bashrc
              nvm install 16
              nvm use 16

              # ===== Install PM2 =====
              npm install -g pm2
              cd ~/app-tier
              npm install
              npm audit fix || true

              # ===== Create systemd service for Node app =====
              sudo tee /etc/systemd/system/myapp.service > /dev/null <<'SERVICE_EOF'
              [Unit]
              Description=Node.js App
              After=network.target

              [Service]
              User=ec2-user
              Environment=PATH=/home/ec2-user/.nvm/versions/node/v16.20.2/bin:/usr/bin:/bin
              WorkingDirectory=/home/ec2-user/app-tier
              ExecStart=/home/ec2-user/.nvm/versions/node/v16.20.2/bin/pm2 start index.js --no-daemon
              Restart=always

              [Install]
              WantedBy=multi-user.target
              SERVICE_EOF

              # ===== Enable and start the service =====
              sudo systemctl daemon-reload
              sudo systemctl enable myapp
              sudo systemctl start myapp

              INNER_EOF
              EOF
*/
user_data = <<-EOF
  #!/bin/bash
  set -e

  # ===== Switch to ec2-user =====
  sudo -iu ec2-user bash <<'INNER_EOF'

  # ===== Copy app-tier from S3 =====
  rm -rf ~/app-tier
  aws s3 cp s3://infra-bucket-254-hadeed/app-tier/ ~/app-tier --recursive
  chown -R ec2-user:ec2-user ~/app-tier
  chmod -R 755 ~/app-tier

  # ===== Install Node.js via NVM =====
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
  source ~/.bashrc
  nvm install 16
  nvm use 16

  # ===== Install PM2 =====
  npm install -g pm2
  cd ~/app-tier
  npm install
  npm audit fix || true

  # ===== Install MySQL client =====
  wget https://dev.mysql.com/get/mysql80-community-release-el9-1.noarch.rpm
  sudo dnf install mysql80-community-release-el9-1.noarch.rpm -y
  sudo rpm --import https://repo.mysql.com/RPM-GPG-KEY-mysql-2023
  sudo dnf install mysql-community-client -y
  mysql --version

  # ===== Create systemd service for Node app =====
  sudo tee /etc/systemd/system/myapp.service > /dev/null <<'SERVICE_EOF'
  [Unit]
  Description=Node.js App
  After=network.target

  [Service]
  User=ec2-user
  Environment=PATH=/home/ec2-user/.nvm/versions/node/v16.20.2/bin:/usr/bin:/bin
  WorkingDirectory=/home/ec2-user/app-tier
  ExecStart=/home/ec2-user/.nvm/versions/node/v16.20.2/bin/pm2 start index.js --no-daemon
  Restart=always

  [Install]
  WantedBy=multi-user.target
  SERVICE_EOF

  # ===== Enable and start the service =====
  sudo systemctl daemon-reload
  sudo systemctl enable myapp
  sudo systemctl start myapp

  INNER_EOF
EOF

  tags = {
    Name = "infra-ec2app-254-hadeed"
  }
}

# IAM INSTANCE PROFILE (for EC2)
################################
resource "aws_iam_instance_profile" "infra_role_profile" {
  name = "infra-role-profile-254-hadeed"
  role = aws_iam_role.infra_role.name
}