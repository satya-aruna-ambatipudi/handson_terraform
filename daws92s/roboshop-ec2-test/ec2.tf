module "roboshop-ec2" {
  #  source = "../terraform-aws-instance"
  ## terraform get -update -> pulls changes in modules
    source = "git::https://github.com/satya-aruna-ambatipudi/handson_terraform.git//daws92s/terraform-aws-instance?ref=main"
    project = var.project
    environment = var.environment
    component = var.component
    sg_ids = var.sg_ids
}


/* • git::https://github.com: The actual Git repository URL.
• //daws92s/terraform-aws-instance: The double slash (//) tells Terraform the folder path inside the repository.
• ?ref=main: Tells Git to use the main branch. 
Exact source path: Make sure the full path satya-aruna-ambatipudi/handson_terraform.git//daws92s/terraform-aws-instance?ref=main is included right after https://github.com.
*/