locals {
  name_prefix = "${var.default_tags["Project"]}-${var.environment}"
  
  common_tags = merge(
    var.default_tags,
    {
      Environment = var.environment
    }
  )
}