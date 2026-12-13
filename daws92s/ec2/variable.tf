# variable "<LABEL>" {
#   type        = <TYPE>
#   default     = <DEFAULT_VALUE>
#   description = "<DESCRIPTION>"
#   sensitive   = <true|false>
#   nullable    = <true|false>
#   ephemeral   = <true|false>
#   const       = <true|false>
#   deprecated  = "<STRING>"

#   validation {
#     condition     = <EXPRESSION>
#     error_message = "<ERROR_MESSAGE>"
#   }
# }

variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "Redhat 9 ami_id"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "free tier elligible"  
}

variable "ec2_tags" {
    type = map(string)
    default = {
      "Name" = "roboshop-example"
      "Project" = "roboshop"
      "Environment" = "dev"
      "Terraform" = true
    }
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]  
}

variable "port" {
    type = number
    default = 0  
}

variable "protocol" {
    type = string
    default = "-1"
}