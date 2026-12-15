
resource "aws_security_group" "ec2_sg" {
  name        = "${local.name_prefix}-sg"
  description = "Controls inbound SSH traffic"
  tags        = local.common_tags

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_ssh_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_server" {
  ami                    = var.instance_config.ami_id
  instance_type          = var.instance_config.instance_type
  monitoring             = var.instance_config.enable_monitoring
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  root_block_device {
    volume_size = var.instance_config.root_volume_size
    volume_type = "gp3"
  }

  # Ephemeral variables cannot be persisted in attributes saved to state (like user_data),
  # so we use only the sensitive variable here.
  user_data = <<-EOF
              #!/bin/bash
              echo "DB_SECRET=${var.db_connection_secret}" >> /etc/environment
              EOF

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-web-01"
    }
  )

  # Ephemeral values can be passed into provisioners or write-only arguments
  provisioner "local-exec" {
    command = "echo 'Registering instance with bootstrap token...' > /dev/null"
    environment = {
      BOOTSTRAP_TOKEN = var.bootstrap_api_token
    }
  }
}
