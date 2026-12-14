resource "aws_route53_record" "roboshop" {
  # count = length(var.component)
  for_each = aws_instance.roboshop
  zone_id = var.zone_id
  # name    = "${var.component[count.index]}.${var.domain_name}"
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
  allow_overwrite = true
}

# create ar53 record with public ip for frontend
resource "aws_route53_record" "frontend" {
  # count = contains(var.component,"frontend") ? 1 : 0
  count = contains(keys(var.instances),"frontend") ? 1 : 0
  zone_id = var.zone_id
  name    = "${var.domain_name}"
  type    = "A"
  ttl     = 1
  # records = [aws_instance.roboshop[index(var.component, "frontend")].public_ip]
  records = [lookup(aws_instance.roboshop,"frontend").public_ip]
  allow_overwrite = true
}