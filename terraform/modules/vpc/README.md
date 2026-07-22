# VPC Module

## Resources

- VPC
- 2 Public Subnets
- 2 Private Subnets
- Internet Gateway
- Elastic IP
- NAT Gateway
- Public Route Table
- Private Route Table
- Route Table Associations

## Inputs

- vpc_cidr
- project_name
- environment
- public_subnet_1_cidr
- public_subnet_2_cidr
- private_subnet_1_cidr
- private_subnet_2_cidr
- availability_zone_1
- availability_zone_2

## Outputs

- vpc_id
- vpc_cidr
- public_subnet_1_id
- public_subnet_2_id
- private_subnet_1_id
- private_subnet_2_id