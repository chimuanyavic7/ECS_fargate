# ECS Task Definition
resource "aws_ecs_task_definition" "back_task" {
  family                   = "backend"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  memory                   = "512"
  cpu                      = "256"
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name  = "backend"
      image = var.backend_image_name #replace you backend images
      #cpu       = 256
      #memory    = 512
      essential = true

      portMappings = [
        {
          containerPort = var.backend_containerPort
          protocol      = "tcp"
        }
      ]

      environment = [
        { name = "DB_HOST", value = "database-1.c7wgs04syvvw.eu-central-1.rds.amazonaws.com" }, // replace your databasw end point
        { name = "DB_PORT", value = "5432" },
        { name = "DB_NAME", value = "postgres" }, 
        { name = "DB_USER", value = "postgres" },
        { name = "DB_PASSWORD", value = "postgres1" }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.backend_logs.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "backend"
        }
      }
    }
  ])
}


# ECS Service

resource "aws_ecs_service" "backend_service" {
  name            = "backend-ecs-service"
  cluster         = aws_ecs_cluster.ecs_cluster.id
  task_definition = aws_ecs_task_definition.back_task.arn
  desired_count   = var.backend_desired_count
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [aws_security_group.sg_public_ecs.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.backend_tg.arn
    container_name   = "backend"
    container_port   = 5000
  }

  depends_on = [
    aws_lb_listener.https_listener,
    aws_lb_listener_rule.backend_rule
  ]
}
