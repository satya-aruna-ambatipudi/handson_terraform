resource "aws_instance" "roboshop" {
  # count = length(var.component)
  for_each = var.instances
  # instance_type = var.envmnt == "dev" ? "t3.micro" : "t3.small"
  instance_type = each.value.instance_type
 # ami           = var.ami_id
  ami = data.aws_ami.joindevops.id

  # vpc_security_group_ids = [aws_security_group.roboshop[count.index].id]
    vpc_security_group_ids = [aws_security_group.roboshop[each.key].id]

    # Executed on the localhost where terraform is running
    provisioner "local-exec" {
        command = "echo Private IP: ${self.private_ip} >> inventory.ini"      
    }

    provisioner "local-exec" {
        command = "echo created resource ${self.id}"     
    }

    provisioner "local-exec" {
        when = destroy
        command = "echo Destroyed resource ${self.id}"
    }
    
    connection {
      type = "ssh"
      user = "ec2-user"
      password = "DevOps321"
      host = self.public_ip
    }

/*     provisioner "remote-exec" {
        inline = [ 
            "sudo dnf install nginx -y" ,
            "sudo systemctl start nginx" ,
            "sudo systemctl enable nginx"
         ]  
    } */

    provisioner "file" {

      source = "./bootstrap.sh"
      destination = "/tmp/bootstrap.sh"
      
    }

    provisioner "remote-exec" {
        inline = [ 
          "chmod +x /tmp/bootstrap.sh" , 
          "sudo sh /tmp/bootstrap.sh"
        ]  
    }
    
    provisioner "remote-exec" {

      when = destroy

      inline = [ 
        "sudo systemctl stop nginx" 
      ] 
    }

  tags = merge( 
    # var.common_tags
    local.common_tags, 
    {
     #   Name = "${var.project}-${var.envmnt}-${var.component[count.index]}"
     Name = "${var.project}-${var.envmnt}-${each.key}"
    }
  )
}

resource "aws_security_group" "roboshop" {
  # count = length((var.component))
  for_each = var.instances
  # name        = "${var.project}-${var.envmnt}-${var.component[count.index]}"
  name          = "${var.project}-${var.envmnt}-${each.key}"
  description = "Allow TLS inbound traffic and all outbound traffic"

#   ingress {
#     from_port        = each.value.port_no
#     to_port          = each.value.port_no
#     protocol         = var.protocol
#     cidr_blocks      = var.cidr
#   }

# block name is the loop variable
  dynamic ingress {
    for_each = var.ingress_rules
        content {   # content block for the content to be repeated
            from_port        = ingress.value.port_no
            to_port          = ingress.value.port_no
            protocol         = "tcp"
            cidr_blocks      = ingress.value.cidr
        }
  }

  egress {
    from_port        = var.port
    to_port          = var.port
    protocol         = var.protocol
    cidr_blocks      = var.cidr
  }

  tags = merge(
    #var.common_tags,
    local.common_tags,
    {
   # Name = "${var.project}-${var.envmnt}-${var.component[count.index]}"
    Name = "${var.project}-${var.envmnt}-${each.key}"
    }
  )

/*     lifecycle {
      create_before_destroy = true
    } */
}