module "roboshop-ec2" {
    source = "../terraform-aws-instance"
    project = var.project
    environment = var.environment
    component = var.component
    sg_ids = var.sg_ids
}