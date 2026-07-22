resource "aws_route53_health_check" "primary" {

  fqdn = var.primary_alb_dns_name

  port = 80

  type = "HTTP"

  resource_path = "/"

  failure_threshold = 3

  request_interval = 30

  tags = {
    Name = "${var.project_name}-${var.environment}-health-check"
  }

}

resource "aws_route53_record" "primary" {

  zone_id = var.hosted_zone_id

  name = var.record_name

  type = "A"

  set_identifier = "primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  alias {

    name = var.primary_alb_dns_name

    zone_id = var.primary_alb_zone_id

    evaluate_target_health = true

  }

  health_check_id = aws_route53_health_check.primary.id

}

resource "aws_route53_record" "secondary" {

  zone_id = var.hosted_zone_id

  name = var.record_name

  type = "A"

  set_identifier = "secondary"

  failover_routing_policy {
    type = "SECONDARY"
  }

  alias {

    name = var.secondary_alb_dns_name

    zone_id = var.secondary_alb_zone_id

    evaluate_target_health = true

  }

}