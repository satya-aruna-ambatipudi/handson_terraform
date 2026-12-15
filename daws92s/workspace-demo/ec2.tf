resource "aws_instance" "workspace-demo" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = lookup(var.envmnt,terraform.workspace)

    vpc_security_group_ids = [aws_security_group.workspace-demo.id]

    tags = {
      Name = "workspace-demo-${terraform.workspace}"
    }
  
}

resource "aws_security_group" "workspace-demo" {
    name = "workspace-demo-${terraform.workspace}" /* if we change this name it forces replacement not update
    it goes into a loop to destroy if we apply but will not destroy as the sg is attached to ec2.connection {
   So, we nee to add lifecycle block to create a new sg and attach to ec2 before dettaching and 
   destoying old sg */   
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
        Name = "workspace-demo-${terraform.workspace}"
    } 

    lifecycle {
      create_before_destroy = true // by default false - terraform first destroys existing and creates new
    }
  
}