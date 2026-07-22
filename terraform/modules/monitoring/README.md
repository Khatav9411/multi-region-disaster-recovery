# Monitoring Module

## Resources

- CloudWatch Log Group
- SNS Topic
- SNS Email Subscription
- CPU Alarm
- EC2 Status Check Alarm

## Inputs

- project_name
- environment
- instance_id
- alarm_email
- cpu_threshold

## Outputs

- log_group_name
- sns_topic_arn
- cpu_alarm_name
- status_alarm_name