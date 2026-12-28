resource "aws_iam_role" "ecs_task_execution_role" {
  name = "ecsTaskExecutionRoleee"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_role_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}


# aws backend secret manager iam-role

# IAM policy for Secrets Manager access
#resource "aws_iam_policy" "ecs_secrets_policy" {
#  name        = "ecs-secrets-manager-policy"
#  description = "Allow ECS to retrieve database credentials"
#
#  policy = jsonencode({
#    Version = "2012-10-17"

#    Statement = [
#      {
#        Effect = "Allow"
#        Action = [
#          "secretsmanager:GetSecretValue"
#        ]

#        Resource = [
#          aws_secretsmanager_secret.backend_db.arn
#        ]
#      }
#    ]
#  })
#}

# Attach Secrets Manager policy to existing ECS execution role
#resource "aws_iam_role_policy_attachment" "ecs_secrets_attachment" {
#  role       = aws_iam_role.ecs_task_execution_role.name
#  policy_arn = aws_iam_policy.ecs_secrets_policy.arn
#}



# IAM policy for Secrets Manager access
# ---------------------------------------
# ECS Secrets Manager IAM Policy
# ---------------------------------------

resource "aws_iam_policy" "ecs_secrets_policy" {
  name        = "ecs-secrets-manager-policy-${var.env}"
  description = "Allows ECS to retrieve RDS-managed credentials"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue"
        ]

        Resource = aws_db_instance.postgres.master_user_secret[0].secret_arn
      }
    ]
  })

  tags = {
    Name        = "ecs-secrets-manager-policy-${var.env}"
    Environment = var.env
  }
}

# ---------------------------------------
# Attach Policy to ECS Task Execution Role
# ---------------------------------------

resource "aws_iam_role_policy_attachment" "ecs_secrets_attachment" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = aws_iam_policy.ecs_secrets_policy.arn
}