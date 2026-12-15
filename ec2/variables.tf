variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "Rhel-9 DevOps"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "free tier instance type"
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "Example_Terraform"
        Terraform = true
        Project = "roboshop"
    }
}

variable "sg_name" {
    type = string
    default = "allow all terraform"
    description = "allow all ips and ports"
}

variable "sg_description" {
    type = string
    default = "allow all inbound and outbound traffic"
    description = "sg description to allow all traffic"
}

variable "sg_from_port" {
    type = number
    default = 0
}

variable "sg_to_port" {
    type = number
    default = 0
}

variable "sg_cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "sg_tags" {
    type = map
    default = {
        Name = "allow-all-terraform"
        Project = "roboshop"
        Terraform = true
        environment = "dev"
    }
}

variable "environment" {
    type = string
    default = "dev"  
}