
################################
# APP-TIER TARGET GROUP
################################
resource "aws_lb_target_group" "infra_targetapp" {
  name        = "infra-targetapp-254-hadeed"
  port        = 4000
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = aws_vpc.infra_vpc.id
  ip_address_type = "ipv4"

  health_check {
    path                = "/health"
    protocol            = "HTTP"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "infra-targetapp-254-hadeed"
  }
}



