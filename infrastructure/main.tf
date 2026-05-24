resource "aws_route53_zone" "zone" {
  provider = aws
  
  name = var.name
}

data "aws_route53_zone" "parent" {
  count = var.add_nameservers_to_parent ? 1 : 0
  provider = aws.parent

  name = var.parent_zone_name
}
resource "aws_route53_record" "parent_ns" {
  count = var.add_nameservers_to_parent ? 1 : 0
  provider = aws.parent

  zone_id = data.aws_route53_zone.parent[0].zone_id
  type    = "NS"

  name    = split(".", var.name)[0]
  ttl     = 300
  records = [
    aws_route53_zone.zone.name_servers[0],
    aws_route53_zone.zone.name_servers[1],
    aws_route53_zone.zone.name_servers[2],
    aws_route53_zone.zone.name_servers[3]
  ]
}

resource "aws_route53_record" "a" {
  for_each = { for rec in var.a_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "A"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "aaaa" {
  for_each = { for rec in var.aaaa_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "AAAA"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "caa" {
  for_each = { for rec in var.caa_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "CAA"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "cname" {
  for_each = { for rec in var.cname_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "CNAME"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "ds" {
  for_each = { for rec in var.ds_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "DS"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "mx" {
  for_each = { for rec in var.mx_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "MX"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "naptr" {
  for_each = { for rec in var.naptr_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "NAPTR"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "ns" {
  for_each = { for rec in var.ns_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "NS"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "ptr" {
  for_each = { for rec in var.ptr_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "PTR"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "spf" {
  for_each = { for rec in var.spf_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "SPF"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "soa" {
  for_each = { for rec in var.soa_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "SOA"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "srv" {
  for_each = { for rec in var.srv_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "SRV"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}
resource "aws_route53_record" "txt" {
  for_each = { for rec in var.txt_records : rec.name => rec }

  zone_id = aws_route53_zone.zone.zone_id
  type    = "TXT"

  name    = each.value.name
  ttl     = each.value.ttl
  records = each.value.records
}