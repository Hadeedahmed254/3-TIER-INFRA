################################
# CREATE AMI FROM WEB EC2
################################
resource "aws_ami_from_instance" "infra_image_web" {
  name                    = "infra-imageweb-254-hadeed"
  description             = "AMI from infra-ec2web-254-hadeed"
  source_instance_id      = aws_instance.infra_ec2_web.id  # Direct reference
  snapshot_without_reboot = true

  tags = {
    Name = "infra-imageweb-254-hadeed"
  }
  
}