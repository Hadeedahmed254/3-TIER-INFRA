################################
# CREATE AMI FROM APP EC2
################################
resource "aws_ami_from_instance" "infra_app_ami" {
  name                    = "infra-imageapp-254-hadeed"
  description             = "AMI created from a fully configured infra-ec2app-254-hadeed instance"
  source_instance_id      = aws_instance.infra_ec2_app.id
  snapshot_without_reboot = true   # Avoids restarting the instance while creating the AMI

  tags = {
    Name        = "infra-imageapp-254-hadeed"
    Environment = "production"    # Optional, helps in identifying AMIs
  }
}







