terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.33.0"
    }
  }
}

provider "aws" {
    region = "us-east-1"

    # Automatically applies tags to every AWS resource created by this provider
  
    # default_tags {
    #     tags = {
    #         Terraform = true
    #         Project   = "Roboshop"
    #     }
    # }
}