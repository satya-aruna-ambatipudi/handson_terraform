variable "instance_type" {
    default = "t3.micro"  
}

variable "sg_ids" {
    type = list   
}

variable "project" {
    type = string
}

variable "environment" {
    type = string  
}

variable "component" {
    type = string  
}

variable "ec2_tags" {
    default = {}   
}