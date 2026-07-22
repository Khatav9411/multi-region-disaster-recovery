# EC2 Module

## Resources

- IAM Role
- IAM Instance Profile
- Launch Template
- Auto Scaling Group

## Inputs

- project_name
- environment
- ami_id
- instance_type
- private_subnet_ids
- ec2_security_group_id
- target_group_arn

## Outputs

- launch_template_id
- autoscaling_group_name
- instance_profile_arn