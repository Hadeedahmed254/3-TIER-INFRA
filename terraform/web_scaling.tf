################################
# WEB-TIER AUTO SCALING GROUP
################################
resource "aws_autoscaling_group" "infra_autoweb" {
  name = "infra-autoweb-254-hadeed"

  launch_template {
    id      = aws_launch_template.infra_tempweb.id
    version = "$Latest"
  }

  vpc_zone_identifier = [
    aws_subnet.web_tier_1a.id,
    aws_subnet.web_tier_1b.id
  ]

  target_group_arns = [
    aws_lb_target_group.infra_targetweb.arn
  ]

  min_size         = 2
  max_size         = 2
  desired_capacity = 2

  health_check_type         = "ELB"
  health_check_grace_period = 180
  default_cooldown          = 120

  tag {
    key                 = "Name"
    value               = "web-server"
    propagate_at_launch = true
  }
}

################################
# TARGET TRACKING SCALING POLICY
################################
resource "aws_autoscaling_policy" "cpu_target_tracking_web" {
  name                   = "cpu-target-tracking-web"
  autoscaling_group_name = aws_autoscaling_group.infra_autoweb.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 30
    # Note: instance warmup handled in ASG default settings for AWS provider v5+
  }
}

################################
# AUTOSCALING NOTIFICATIONS
################################
resource "aws_autoscaling_notification" "asg_notifications_web" {
  group_names = [aws_autoscaling_group.infra_autoweb.name]
  topic_arn   = aws_sns_topic.infra_sns_web.arn

  notifications = [
    "autoscaling:EC2_INSTANCE_LAUNCH",
    "autoscaling:EC2_INSTANCE_TERMINATE",
    "autoscaling:EC2_INSTANCE_LAUNCH_ERROR",
    "autoscaling:EC2_INSTANCE_TERMINATE_ERROR"
  ]
}