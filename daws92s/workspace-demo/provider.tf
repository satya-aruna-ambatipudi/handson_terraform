terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.70.0"
    }
  }

# we need to run terraform init -reconfigure - if we change terraform configuration
# the backend state file copy is created and moved under a filder with workspace name as soon as we create a new workspace
  backend "s3" {
    bucket = "terraform-remote-state-92s"
    key = "workspace-demo.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true    
  }
}

provider "aws" {
    region = "us-east-1"  
}