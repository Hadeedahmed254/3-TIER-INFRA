################################
# WEB-TIER INTERNET-FACING ALB
################################
resource "aws_lb" "infra_externallb_web" {
  name               = "infra-externallbweb-254-hadeed"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.infra_load_sg.id
  ]

  subnets = [
    aws_subnet.web_tier_1a.id,
    aws_subnet.web_tier_1b.id
  ]

  enable_deletion_protection = false
  idle_timeout              = 60

  tags = {
    Name = "infra-externallbweb-254-hadeed"
  }
}

################################
# WEB-TIER LISTENER
################################
resource "aws_lb_listener" "infra_web_listener" {
  load_balancer_arn = aws_lb.infra_externallb_web.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.infra_targetweb.arn
  }
}
