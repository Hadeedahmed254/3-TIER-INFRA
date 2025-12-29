################################
# APP-TIER AUTO SCALING GROUP
################################
resource "aws_autoscaling_group" "infra_autoapp" {
  name                      = "infra-autoapp-254-hadeed"
  launch_template {
    id      = aws_launch_template.infra_tempapp.id
    version = "$Latest"
  }

  vpc_zone_identifier = [
    aws_subnet.app_tier_1a.id,
    aws_subnet.app_tier_1b.id
  ]

  # Updated target group
  target_group_arns = [aws_lb_target_group.infra_targetapp.arn]

  min_size         = 2
  max_size         = 2
  desired_capacity = 2

  health_check_type         = "ELB"
  health_check_grace_period = 60
  default_cooldown          = 30

  tag {
    key                 = "Name"
    value               = "app-server"
    propagate_at_launch = true
  }
}

################################
# TARGET TRACKING SCALING POLICY
################################
resource "aws_autoscaling_policy" "cpu_target_tracking" {
  name                   = "cpu-target-tracking"
  autoscaling_group_name = aws_autoscaling_group.infra_autoapp.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 30
    # estimated_instance_warmup removed for AWS provider v5+
  }
}

################################
# AUTOSCALING NOTIFICATIONS
################################
resource "aws_autoscaling_notification" "asg_notifications" {
  group_names = [aws_autoscaling_group.infra_autoapp.name]
  topic_arn   = aws_sns_topic.infra_sns_app.arn

  notifications = [
    "autoscaling:EC2_INSTANCE_LAUNCH",
    "autoscaling:EC2_INSTANCE_TERMINATE",
    "autoscaling:EC2_INSTANCE_LAUNCH_ERROR",
    "autoscaling:EC2_INSTANCE_TERMINATE_ERROR"
  ]
}
