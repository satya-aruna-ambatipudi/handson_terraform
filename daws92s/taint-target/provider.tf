terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.70.0"
    }
  }

# we need to run terraform init -reconfigure - if we change terraform configuration
  backend "s3" {
    bucket = "terraform-remote-state-92s"
    key = "remote-taint-target.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true    
  }
}

provider "aws" {
    region = "us-east-1"  
}