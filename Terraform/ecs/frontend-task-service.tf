

# ECS Task Definition
resource "aws_ecs_task_definition" "front_task" {
  family                   = "front-ecs-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  memory                   = "512"
  cpu                      = "256"
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn
  #task_role_arn            = var.api_task_role_arn


  container_definitions = jsonencode([
    {
      name  = "frontend"
      image = var.frontend_image_name # Replace you frontend image
      #cpu       = 256
      #memory    = 512
      essential = true
      portMappings = [
        {
          containerPort = var.frontend_containerPort
          protocol      = "tcp"

        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.frontend_logs.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "frontend"
        }
      }
    }
  ])
}



# ECS Service
resource "aws_ecs_service" "front_service" {
  name                 = "frontend-service"
  cluster              = aws_ecs_cluster.ecs_cluster.id
  task_definition      = aws_ecs_task_definition.front_task.arn
  desired_count        = var.frontend_desired_count
  launch_type          = "FARGATE"
  force_new_deployment = true

  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200
  health_check_grace_period_seconds  = 90

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [aws_security_group.sg_public_ecs.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.frontend_tg.arn
    container_name   = "frontend"
    container_port   = var.frontend_containerPort
  }

  depends_on = [
    aws_lb_listener.https_listener
  ]

  lifecycle {
    ignore_changes = [task_definition]
  }

}
