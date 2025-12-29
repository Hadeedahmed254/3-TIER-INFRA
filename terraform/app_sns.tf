################################
# SNS TOPIC
################################
resource "aws_sns_topic" "infra_sns_app" {
  name         = "infra-snsapp-254-hadeed"
  display_name = "infra-snsapp-254-hadeed"
}

################################
# SNS EMAIL SUBSCRIPTION
################################
resource "aws_sns_topic_subscription" "infra_sns_email" {
  topic_arn = aws_sns_topic.infra_sns_app.arn
  protocol  = "email"
  endpoint  = "hadeeda5@gmail.com"
}
/*

*/