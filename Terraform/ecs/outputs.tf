# =====================================================
# 1. NAMESERVER OUTPUT
# =====================================================

output "route53_nameservers" {
  description = "Route 53 public hosted zone nameservers"
  value       = aws_route53_zone.main.name_servers
}


# Output RDS endpoint (not the password)
output "backend_db_endpoint" {
  description = "PostgreSQL RDS endpoint"
  value       = aws_db_instance.postgres.endpoint
}