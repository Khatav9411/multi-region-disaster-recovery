resource "aws_iam_role" "ec2_role" {

  name = "${var.project_name}-${var.environment}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "this" {

  name = "${var.project_name}-${var.environment}-profile"

  role = aws_iam_role.ec2_role.name

}

resource "aws_launch_template" "this" {

  name_prefix = "${var.project_name}-${var.environment}-"

  image_id = var.ami_id

  instance_type = var.instance_type

  vpc_security_group_ids = [
    var.ec2_security_group_id
  ]

  iam_instance_profile {
    arn = aws_iam_instance_profile.this.arn
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  monitoring {
    enabled = true
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    set -xe

    exec > >(tee /var/log/user-data.log | logger -t user-data) 2>&1

    dnf clean all
    dnf makecache

    dnf install -y nginx

    systemctl enable nginx
    systemctl restart nginx

    mkdir -p /usr/share/nginx/html

    cat > /usr/share/nginx/html/index.html <<HTML
    <html>
    <body>
    <h1>Multi Region DR Project</h1>
    </body>
    </html>
    HTML

    systemctl status nginx
    EOF
  )

}


resource "aws_autoscaling_group" "this" {

  name = "${var.project_name}-${var.environment}-asg"

  desired_capacity = var.desired_capacity

  min_size = var.min_size

  max_size = var.max_size

  vpc_zone_identifier = var.private_subnet_ids

  target_group_arns = [
    var.target_group_arn
  ]

  launch_template {

    id = aws_launch_template.this.id

    version = "$Latest"

  }

  health_check_type = "EC2"

  tag {

    key = "Name"

    value = "${var.project_name}-${var.environment}-ec2"

    propagate_at_launch = true

  }

}