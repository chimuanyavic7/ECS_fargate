# Create Secrets Manager secret
#resource "aws_secretsmanager_secret" "backend_db" {
#  name        = "production/backend/database2"
#  description = "Production RDS credentials for ECS backend"
#
# recovery_window_in_days = 0
#
#  tags = {
#    Env         = var.env
#    Application = "backend-family"
#    Name        = "Ecs-fargate-secret1"
#
#  }
#}