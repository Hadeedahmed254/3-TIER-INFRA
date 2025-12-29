################################
# APP-TIER INTERNAL LOAD BALANCER
################################
resource "aws_lb" "infra_internallb_app" {
  name               = "infra-internallbapp-254-hadeed"
  internal           = true    # Internal ALB
  load_balancer_type = "application"
  security_groups    = [aws_security_group.infra_internetlb_sg.id]
  subnets = [
    aws_subnet.app_tier_1a.id,
    aws_subnet.app_tier_1b.id
  ]

  enable_deletion_protection = false
  idle_timeout              = 60

  tags = {
    Name = "infra-internallbapp-254-hadeed"
  }
}

################################
# APP-TIER LISTENER
################################
resource "aws_lb_listener" "infra_app_listener" {
  load_balancer_arn = aws_lb.infra_internallb_app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.infra_targetapp.arn
  }
}



