resource "aws_instance" "taint-target" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"

    vpc_security_group_ids = [aws_security_group.taint-target.id]

    tags = {
      Name = "taint-target"
    }
  
}

resource "aws_security_group" "taint-target" {
    name = "taint-target" 
    description = "all all inbound and outbound traffic"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    ingress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]        
    }

    tags = {
        Name = "taint-target"
    } 
  
}