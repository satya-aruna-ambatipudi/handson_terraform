# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_instance" "import-demo" {
  ami                                  = "ami-0055977a6e828a4f4"
  instance_type                        = "t3.micro"
  tags = {
    Name = "import-demo"
  }
  vpc_security_group_ids      = ["sg-076823039f3594caf"]
  
}
