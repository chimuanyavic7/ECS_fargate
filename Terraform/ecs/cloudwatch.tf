
# =====================================================
# CLOUDWATCH LOG GROUPS
# =====================================================

resource "aws_cloudwatch_log_group" "frontend_logs" {
  name              = "/ecs/frontend"
  retention_in_days = 14

  tags = {
    Name = "frontend-logs"
    Env  = var.env
  }
}

resource "aws_cloudwatch_log_group" "backend_logs" {
  name              = "/ecs/backend"
  retention_in_days = 14

  tags = {
    Name = "backend-logs"
    Env  = var.env
  }
}

# =====================================================
# ECS TASK EXECUTION ROLE CLOUDWATCH PERMISSIONS
# =====================================================

resource "aws_iam_role_policy_attachment" "ecs_cloudwatch_logs" {
  role = aws_iam_role.ecs_task_execution_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}
