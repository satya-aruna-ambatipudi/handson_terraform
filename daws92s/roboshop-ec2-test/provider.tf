terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }
  
  backend "s3" {
    bucket = "terraform-remote-state-92s"
    key = "terraform-ec2-test-module.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  }
}
 
provider "aws" {
  region = "us-east-1"
}