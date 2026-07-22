resource "aws_cloudwatch_log_group" "this" {
  name              = "/aws/${var.project_name}/${var.environment}"
  retention_in_days = 30
}

############################################
# SNS Topic
############################################

resource "aws_sns_topic" "this" {
  name = "${var.project_name}-${var.environment}-alerts"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.this.arn
  protocol  = "email"
  endpoint  = var.alarm_email
}

############################################
# ALB 5XX Alarm
############################################

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {

  alarm_name          = "${var.project_name}-${var.environment}-alb-5xx"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 2

  metric_name         = "HTTPCode_ELB_5XX_Count"

  namespace           = "AWS/ApplicationELB"

  period              = 300

  statistic           = "Sum"

  threshold           = 1

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.this.arn
  ]
}

############################################
# Healthy Hosts Alarm
############################################

resource "aws_cloudwatch_metric_alarm" "healthy_hosts" {

  alarm_name          = "${var.project_name}-${var.environment}-healthy-hosts"

  comparison_operator = "LessThanThreshold"

  evaluation_periods  = 2

  metric_name         = "HealthyHostCount"

  namespace           = "AWS/ApplicationELB"

  period              = 300

  statistic           = "Average"

  threshold           = 1

  dimensions = {
    TargetGroup  = var.target_group_arn_suffix
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.this.arn
  ]
}

############################################
# UnHealthy Hosts Alarm
############################################

resource "aws_cloudwatch_metric_alarm" "unhealthy_hosts" {

  alarm_name          = "${var.project_name}-${var.environment}-unhealthy-hosts"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 2

  metric_name         = "UnHealthyHostCount"

  namespace           = "AWS/ApplicationELB"

  period              = 300

  statistic           = "Average"

  threshold           = 0

  dimensions = {
    TargetGroup  = var.target_group_arn_suffix
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.this.arn
  ]
}