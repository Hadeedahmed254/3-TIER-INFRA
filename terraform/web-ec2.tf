################################
# EC2 INSTANCE FOR WEB-TIER
################################
resource "aws_instance" "infra_ec2_web" {
  ami                    = "ami-068c0051b15cdb816"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.web_tier_1a.id

  vpc_security_group_ids = [aws_security_group.infra_web_sg.id]
  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.infra_role_profile_2.name

  user_data = <<-EOF
    #!/bin/bash
    set -e

    # Switch to ec2-user home
    cd /home/ec2-user

    # Copy web-tier code from S3
    aws s3 cp s3://infra-bucket-254-hadeed/web-tier web-tier --recursive

    chown -R ec2-user:ec2-user /home/ec2-user
    chmod -R 755 /home/ec2-user

    # Install Node.js using NVM (for ec2-user)
    su - ec2-user << 'EOT'
      curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
      source ~/.bashrc
      nvm install 16
      nvm use 16

      cd /home/ec2-user/web-tier
      npm install
      npm run build
    EOT

    # Install NGINX
    yum install nginx -y

    cd /etc/nginx
    mv nginx.conf nginx-backup.conf

    # Copy nginx.conf from S3
    aws s3 cp s3://infra-bucket-254-hadeed/nginx.conf nginx.conf

    systemctl restart nginx
    systemctl enable nginx
  EOF

  tags = {
    Name = "infra-ec2web-254-hadeed"
  }
}

################################
# IAM INSTANCE PROFILE
################################
resource "aws_iam_instance_profile" "infra_role_profile_2" {
  name = "infra-role-profile2-2-254-hadeed"
  role = aws_iam_role.infra_role.name
}
