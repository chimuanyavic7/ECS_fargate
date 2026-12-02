#ECS
variable "ecs_cluster_name" {}
variable "frontend_containerPort" {}
variable "frontend_image_name" {}
variable "backend_containerPort" {}
variable "backend_image_name" {}
variable "backend_desired_count" {}
variable "frontend_desired_count" {}
variable "env" {}
variable "alb_name" {}
variable "frontend_alb_tg" {}
variable "backend_alb_tg" {}
variable "aws_region" {}


variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}
