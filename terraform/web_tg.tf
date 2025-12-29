################################
# WEB-TIER TARGET GROUP for external load balancer
################################
resource "aws_lb_target_group" "infra_targetweb" {
  name        = "infra-targetweb-254-hadeed"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = aws_vpc.infra_vpc.id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "infra-targetweb-254-hadeed"
  }
}
