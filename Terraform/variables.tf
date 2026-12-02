variable "aws_region" {}


variable "vpc_cidr_block" {}
variable "vpc_name" {}
variable "env" {}
variable "igw_name" {}
variable "public_subnet_count" {}
variable "public_subnet_cidr_block" {
  type = list(string)
}
variable "availability_zones" {
  type = list(string)
}
variable "public_subnet_name" {}
variable "private_subnet_count" {}
variable "private_subnet_cidr_block" {
  type = list(string)
}
variable "private_subnet_name" {}
variable "public_route_table_name" {}
variable "private_route_table_name" {}
variable "eip_name" {}
variable "nat_gateway_name" {}



#ECS
variable "ecs_cluster_name" {}
variable "frontend_containerPort" {}
variable "frontend_image_name" {}
variable "backend_containerPort" {}
variable "backend_image_name" {}
variable "backend_desired_count" {}
variable "frontend_desired_count" {}
variable "alb_name" {}
variable "frontend_alb_tg" {}
variable "backend_alb_tg" {}




