################################
# WEB-TIER LAUNCH TEMPLATE
################################
resource "aws_launch_template" "infra_tempweb" {
  name_prefix   = "infra-tempweb-254-hadeed"
  description   = "just for practice"
  image_id      = aws_ami_from_instance.infra_image_web.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.infra_web_sg.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.infra_role_profile_2.name
  }

  lifecycle {
    create_before_destroy = true
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "infra-tempweb-254-hadeed"
    }
  }
}
