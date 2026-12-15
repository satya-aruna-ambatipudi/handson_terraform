terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.70.0"
    }
  }

# we need to run terraform init -reconfigure - if we change terraform configuration
# the backend state file copy is created and moved under a filder with workspace name as soon as we create a new workspace
   
  # we need to reconfigure the backend every time we want to switch the env using
  # terraform init -reconfigure -backend-config=prod/backend.tfvars for prod and
  # terraform init -reconfigure -backend-config=dev/backend.tfvars for dev
  # Also we need to select the appropriate tfvars file to plan or apply config
  # terraform plan -var-file=dev/dev.tfvars
  # terraform plan -var-file=prod/prod.tfvars
  
  backend "s3" {
 
  }
}

provider "aws" {
    region = "us-east-1"  
}