#output "instance_public_dns" {
# description = "Public DNS of the EC2 instance"
# value       = module.ec2.instance_public_dns
#}



output "route53_nameservers" {
  description = "Route 53 nameservers from ECS module"
  value       = module.ecs.route53_nameservers
}


# Output RDS endpoint (not the password)
output "backend_db_endpoint" {
  description = "PostgreSQL RDS endpoint"
  value       = module.ecs.backend_db_endpoint
}