# 🌍 Multi-Region Disaster Recovery on AWS using Terraform

[![Terraform](https://img.shields.io/badge/Terraform-1.14-blueviolet?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)](https://aws.amazon.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📌 Project Overview

This project demonstrates a **Production-Ready Multi-Region Disaster Recovery (DR) Architecture** on AWS using **Terraform**.

The infrastructure is deployed in **two AWS Regions**:

- 🇮🇪 **Primary Region:** Europe (Ireland) - `eu-west-1`
- 🇦🇺 **Disaster Recovery Region:** Asia Pacific (Sydney) - `ap-southeast-2`

The project is designed to provide:

- High Availability
- Disaster Recovery
- Infrastructure as Code (IaC)
- Auto Scaling
- Application Load Balancing
- Cross-Region S3 Replication
- CloudWatch Monitoring
- SNS Notifications

---

# 🏗 Architecture

> **Architecture Diagram**

```
                     Internet
                         │
                  ┌─────────────┐
                  │     ALB     │
                  └──────┬──────┘
                         │
                 Target Group
                         │
               Auto Scaling Group
                  │           │
             EC2 Instance  EC2 Instance
                  │
                Private Subnet
                  │
             Amazon RDS MySQL
                  │
                 VPC
                  │
     Cross Region S3 Replication
                  │
      ┌──────────────────────────┐
      │                          │
Ireland (Primary)        Sydney (Disaster Recovery)
```

---

# 🚀 Features

- Multi-Region Infrastructure
- Terraform Modules
- Custom VPC
- Public & Private Subnets
- Internet Gateway
- NAT Gateway
- Route Tables
- Security Groups
- EC2 Auto Scaling Group
- Application Load Balancer
- Amazon RDS MySQL
- S3 Cross-Region Replication
- CloudWatch Monitoring
- SNS Alert Notifications
- Disaster Recovery Simulation

---

# 🛠 Technologies Used

- Terraform
- AWS EC2
- AWS VPC
- AWS ALB
- AWS Auto Scaling
- AWS IAM
- AWS RDS
- AWS S3
- AWS CloudWatch
- AWS SNS
- AWS Route Tables
- AWS Security Groups

---

# 📂 Project Structure

```
multi-region-disaster-recovery
│
├── terraform
│   │
│   ├── ireland
│   │     ├── backend.tf
│   │     ├── main.tf
│   │     ├── provider.tf
│   │     ├── terraform.tfvars
│   │     └── variables.tf
│   │
│   ├── sydney
│   │     ├── backend.tf
│   │     ├── main.tf
│   │     ├── provider.tf
│   │     ├── terraform.tfvars
│   │     └── variables.tf
│   │
│   └── modules
│         ├── alb
│         ├── ec2
│         ├── monitoring
│         ├── networking
│         ├── rds
│         ├── s3
│         └── security
│
├── README.md
└── .gitignore
```

---

# 🌐 Infrastructure Components

## Networking

- Custom VPC
- Public Subnets
- Private Subnets
- Internet Gateway
- NAT Gateway
- Route Tables

---

## Compute

- Launch Template
- Auto Scaling Group
- Amazon Linux 2023
- Nginx Web Server

---

## Load Balancing

- Application Load Balancer
- Target Group
- Health Checks

---

## Database

- Amazon RDS MySQL

---

## Storage

- Amazon S3
- Cross-Region Replication

---

## Monitoring

- CloudWatch Alarms
- SNS Email Notifications

---

# ⚙ Deployment

## Clone Repository

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/multi-region-disaster-recovery.git
```

---

## Deploy Ireland

```bash
cd terraform/ireland

terraform init

terraform plan

terraform apply
```

---

## Deploy Sydney

```bash
cd terraform/sydney

terraform init

terraform plan

terraform apply
```

---

# 📊 Monitoring

CloudWatch Alarms Monitor

- Healthy Hosts
- Unhealthy Hosts
- ALB 5XX Errors

SNS sends email notifications whenever an alarm enters the ALARM state.

---

# 🪣 Cross Region Replication

Primary Bucket

```
Ireland
```

↓

Replication

↓

Destination Bucket

```
Sydney
```

This ensures object replication for disaster recovery.

---

# 🔥 Disaster Recovery Simulation

## Primary Region

Ireland

Application URL

```
http://<Ireland-ALB-DNS>
```

---

## DR Region

Sydney

Application URL

```
http://<Sydney-ALB-DNS>
```

---

## Failover Test

1. Scale Ireland Auto Scaling Group to 0.
2. Verify Ireland ALB becomes unavailable.
3. Access Sydney ALB.
4. Application remains available.
5. Restore Ireland ASG.
6. Verify recovery.

---

# 📸 Screenshots

Add screenshots here.

```
screenshots/
│
├── ireland-alb.png
├── sydney-alb.png
├── autoscaling-group.png
├── target-group.png
├── cloudwatch.png
├── s3-replication.png
├── terraform-apply.png
└── architecture.png
```

---

# 📈 Results

✅ Multi-Region Infrastructure

✅ Disaster Recovery Environment

✅ Infrastructure as Code

✅ Auto Scaling

✅ Application Load Balancer

✅ Cross Region Replication

✅ Cloud Monitoring

✅ SNS Alerts

✅ Successful Disaster Recovery Simulation

---

# 📚 Key Learnings

- Terraform Module Design
- AWS Networking
- High Availability Architecture
- Disaster Recovery Planning
- Auto Scaling
- Load Balancing
- Cross-Region Replication
- CloudWatch Monitoring
- SNS Notifications
- Infrastructure Automation

---

# 💰 Cost Optimization

To avoid AWS charges after testing:

```bash
terraform destroy
```

Run for both:

```
terraform/ireland
terraform/sydney
```
