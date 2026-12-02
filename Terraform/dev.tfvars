
env                       = "dev"
aws_region                = "eu-central-1"
vpc_cidr_block            = "10.16.0.0/16"
vpc_name                  = "eks-vpc"
igw_name                  = "eks-igw"
public_subnet_count       = 2
public_subnet_cidr_block  = ["10.16.0.0/20", "10.16.16.0/20"]
availability_zones        = ["eu-central-1a", "eu-central-1b"]
public_subnet_name        = "eks-public-subnet"
private_subnet_count      = 2
private_subnet_cidr_block = ["10.16.128.0/20", "10.16.144.0/20"]
private_subnet_name       = "eks-private-subnet"
public_route_table_name   = "eks-public-rt"
private_route_table_name  = "eks-private-rt"
eip_name                  = "eks-eip"
nat_gateway_name          = "eks-ngw"


#ecs
ecs_cluster_name       = "my-ecs-cluster"
frontend_containerPort = 8080
frontend_image_name    = "943436167144.dkr.ecr.eu-central-1.amazonaws.com/frontend-jerney:v2"
backend_containerPort  = 5000
backend_image_name     = "943436167144.dkr.ecr.eu-central-1.amazonaws.com/backendend-jerney:v4"
frontend_desired_count = "2"
backend_desired_count  = "2"
alb_name               = "ecs-alb"
frontend_alb_tg        = "frontend_alb_tg"
backend_alb_tg         = "backend_alb_tg"


