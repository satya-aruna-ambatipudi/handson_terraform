# can not be overriden
locals {
    Name = "${var.project}-${var.envmnt}"

common_tags = {
    Project = var.project
    Environment = var.envmnt
    Terraform = true
}

final_tags = merge(
    local.common_tags,
    {
        Name = "${local.Name}-locals-demo"
    }
)
}
