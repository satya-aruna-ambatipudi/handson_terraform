module "roboshop-ec2" {
  #  source = "../terraform-aws-instance"
  ## terraform get -update -> pulls changes in modules
    source = "git::https://github.com/satya-aruna-ambatipudi/handson_terraform/tree/main/daws92s/terraform-aws-instance"
    project = var.project
    environment = var.environment
    component = var.component
    sg_ids = var.sg_ids
}