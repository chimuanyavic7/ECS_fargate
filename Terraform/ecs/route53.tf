
# =====================================================
# 1. CREATE PUBLIC HOSTED ZONE
# =====================================================

resource "aws_route53_zone" "main" {
  name = "vikkychi.site"

  tags = {
    Name = "vikkychi.site"
    Env  = var.env
  }
}

# =====================================================
# 2. DOMAIN ALIAS RECORDS
# =====================================================

resource "aws_route53_record" "alias_a_records" {
  for_each = toset([
    "vikkychi.site",
    "www.vikkychi.site"
  ])

  zone_id = aws_route53_zone.main.zone_id
  name    = each.value
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}
