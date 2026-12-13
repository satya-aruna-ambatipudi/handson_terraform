resource "aws_instance" "example" {

  instance_type = var.instance_type
  ami           = var.ami_id

  vpc_security_group_ids = [aws_security_group.example.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "example" {

  name        = "example"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port        = var.port
    to_port          = var.port
    protocol         = var.protocol
    cidr_blocks      = var.cidr
  }

  egress {
    from_port        = var.port
    to_port          = var.port
    protocol         = var.protocol
    cidr_blocks      = var.cidr
  }

  tags = {
    Name = "roboshop-example"
  }
}