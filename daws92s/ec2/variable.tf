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

    validation {
        condition = contains(["t3.micro","t3.small","t3.medium","t3.large"],var.instance_type)
        error_message = "instance type should be one of t3.micro,t3.small,t3.medium,t3.large"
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

variable "envmnt" {
    type = string
    default = "dev"  
}

variable "project" {
    type = string
    default = "roboshop"
}

# variable for count based loop for list

variable "component" {
    type = list
    default = ["mongodeb","redis","mysql","frontend"]  
}

# variable for for_each loop map or set

variable "instances" {
    type = map(map(string))
    default = {
    #   mongodb = {
    #     instance_type = "t3.micro"
    #     port_no = 27017
    #   },
    #   redis = {
    #     instance_type = "t3.micro"
    #     port_no = 6379
    #   }
    #   mysql = {
    #     instance_type = "t3.micro"
    #     port_no = 3306
    #   },
      frontend = {
        instance_type = "t3.micro"
        port_no = 80
      }
    }
  
}

# variable for dynamic block - map or set

variable "ingress_rules" {
    default = {
        ssh = {
            port_no = 22
            cidr = ["0.0.0.0/0"]
        } ,
        http = {
            port_no = 80
            cidr = ["0.0.0.0/0"]
        },/*
        https = {
            port_no = 443
            cidr = ["0.0.0.0/0"]
        } */
    }
  
}

variable "zone_id" {
    type = string
    default = "Z035824316LQSIE0W55SY"
  
}

variable "domain_name" {
    type = string
    default = "asadaws2026.online"
  
}