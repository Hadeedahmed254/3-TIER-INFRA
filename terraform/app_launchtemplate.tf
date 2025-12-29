################################
# LAUNCH TEMPLATE FOR APP-TIER
################################
resource "aws_launch_template" "infra_tempapp" {
  name_prefix   = "infra-tempapp-254-hadeed"
  description   = "just for practice"
  image_id      = aws_ami_from_instance.infra_app_ami.id
  instance_type = "t3.micro"

  key_name = null  # No SSH key

  vpc_security_group_ids = [aws_security_group.infra_app_sg.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.infra_role_profile.name
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "infra-tempapp-254-hadeed"
    }
  }

  # Optional: auto-scaling guidance (latest defaults)
  lifecycle {
    create_before_destroy = true
  }
}
