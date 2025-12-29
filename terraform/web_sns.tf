################################
# WEB-TIER SNS TOPIC
################################
resource "aws_sns_topic" "infra_sns_web" {
  name        = "infra-snsweb-254-hadeed"
  display_name = "infra-snsweb-254-hadeed"
}

################################
# EMAIL SUBSCRIPTION
################################
resource "aws_sns_topic_subscription" "infra_sns_web_email" {
  topic_arn = aws_sns_topic.infra_sns_web.arn
  protocol  = "email"
  endpoint  = "hadeeda5@gmail.com"
}