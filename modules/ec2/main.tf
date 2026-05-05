# Fetch the latest Amazon Linux 2023 AMI — avoids hardcoding an AMI ID per region
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

resource "aws_instance" "this" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name # set to null if no SSH key needed

  # Minimal bootstrap: update packages on first boot
  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
  EOF

  # Prevent accidental termination in prod — set to false in dev for easy teardown
  disable_api_termination = var.enable_termination_protection

  root_block_device {
    volume_size           = var.root_volume_size_gb
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true # encrypt root volume at rest
  }

  tags = { Name = "${var.project_name}-${var.environment}-ec2" }
}
