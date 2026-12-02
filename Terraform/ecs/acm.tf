
# Find existing Route 53 hosted zone
#data "aws_route53_zone" "main" {
#  name         = "vikkychi.site"
#  private_zone = false
#}


# =====================================================
# 1. REQUEST SSL CERTIFICATE
# =====================================================

resource "aws_acm_certificate" "cert" {
  domain_name               = "vikkychi.site"
  subject_alternative_names = ["www.vikkychi.site"]
  validation_method         = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

# =====================================================
# 2. CREATE DNS VALIDATION RECORDS
# =====================================================

resource "aws_route53_record" "cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.cert.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true

  zone_id = aws_route53_zone.main.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 60
  records = [each.value.record]
}

# =====================================================
# 3. VALIDATE SSL CERTIFICATE
# =====================================================

resource "aws_acm_certificate_validation" "cert" {
  certificate_arn = aws_acm_certificate.cert.arn

  validation_record_fqdns = [
    for record in aws_route53_record.cert_validation :
    record.fqdn
  ]
}
