# Generate a secure database password
#resource "random_password" "db_password" {
#  length           = 24
#  special          = true
#  override_special = "!#$%&*()-_=+[]{}<>:?"
#}


# Store the generated credentials as a secret value
#resource "aws_secretsmanager_secret_version" "backend_db_version" {
#  secret_id = aws_secretsmanager_secret.backend_db.id
#
#  secret_string = jsonencode({
#    DB_PASSWORD = random_password.db_password.result
#    DB_HOST     = aws_db_instance.postgres.address
#  })
#
#  depends_on = [aws_db_instance.postgres]
#}



# ---------------------------------------
# RDS Subnet Group
# ---------------------------------------

resource "aws_db_subnet_group" "backend_db_subnet" {
  name       = "backend-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "ecs-fargate-Postgres-Subnet"
    Env  = var.env
  }
}



# ---------------------------------------
# RDS PostgreSQL Instance
# ---------------------------------------

resource "aws_db_instance" "postgres" {
  identifier = "backend-postgres-db"

  engine         = "postgres"
  engine_version = "16"
  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 30
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = "postgres"
  username = "postgres"
  #password = random_password.db_password.result   # used because terraform generated a ramdom password
  port     = 5432

  # RDS automatically manages credentials through Secrets Manager
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.backend_db_subnet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  multi_az            = false

  backup_retention_period = 1

  auto_minor_version_upgrade = true
  deletion_protection        = false # in production keep as true
  skip_final_snapshot        = true  # in production keep as false
  # final_snapshot_identifier  = "backend-postgres-final-snapshot"


  tags = {
    Name        = "backend-postgres-db"
    Environment = var.env
  }
}



