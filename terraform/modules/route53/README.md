# Route53 Module

## Resources

- Route53 Health Check
- Primary Failover Record
- Secondary Failover Record

## Inputs

- hosted_zone_id
- record_name
- primary_alb_dns_name
- primary_alb_zone_id
- secondary_alb_dns_name
- secondary_alb_zone_id

## Outputs

- health_check_id
- primary_record_fqdn
- secondary_record_fqdn