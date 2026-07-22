output "log_group_name" {

  value = aws_cloudwatch_log_group.this.name

}

output "sns_topic_arn" {

  value = aws_sns_topic.this.arn

}

# output "cpu_alarm_name" {

#   value = aws_cloudwatch_metric_alarm.cpu.alarm_name

# }

# output "status_alarm_name" {

#   value = aws_cloudwatch_metric_alarm.status_check.alarm_name

# }

output "alb_5xx_alarm_name" {
  value = aws_cloudwatch_metric_alarm.alb_5xx.alarm_name
}

output "healthy_hosts_alarm_name" {
  value = aws_cloudwatch_metric_alarm.healthy_hosts.alarm_name
}

output "unhealthy_hosts_alarm_name" {
  value = aws_cloudwatch_metric_alarm.unhealthy_hosts.alarm_name
}