resource "aws_instance" "import-demo" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"
    vpc_security_group_ids = ["sg-076823039f3594caf"]
    tags = {
        Name = "import-demo"      
    }
}

