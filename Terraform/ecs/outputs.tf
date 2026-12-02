# =====================================================
# 1. NAMESERVER OUTPUT
# =====================================================

output "route53_nameservers" {
  description = "Route 53 public hosted zone nameservers"
  value       = aws_route53_zone.main.name_servers
}