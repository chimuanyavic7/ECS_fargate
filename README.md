# AWS ECS Fargate Deployment with Terraform and GitHub Actions

## Project Overview

This project demonstrates the deployment of a containerized full-stack application on Amazon Web Services (AWS) using Infrastructure as Code (IaC), Docker containerization, and Continuous Integration and Continuous Deployment (CI/CD).

The infrastructure is provisioned using Terraform, while application workloads are deployed using Amazon Elastic Container Service (ECS) with AWS Fargate.

The architecture consists of a frontend application and a backend API running as independent ECS services behind an internet-facing Application Load Balancer (ALB). Amazon RDS PostgreSQL provides persistent database storage, while AWS Secrets Manager securely manages database credentials.

GitHub Actions automates the application delivery process, including secret scanning, Docker image building, Amazon ECR image publishing, and ECS deployments.

The project implements modern cloud engineering and DevOps practices, focusing on automation, scalability, security, high availability, and infrastructure management.

---

## Project Architecture

The application follows a multi-tier architecture with public and private network segmentation.

### High-Level Architecture

```text
                              INTERNET
                                  |
                                  |
                           Amazon Route 53
                                  |
                                  |
                      Application Load Balancer
                                  |
                           HTTPS - Port 443
                                  |
                       AWS Certificate Manager
                                  |
                    +-------------+-------------+
                    |                           |
              Frontend Routing             Backend Routing
                    |                           |
                    |                       /api/*
                    |                           |
             Frontend Target              Backend Target
                 Group                         Group
                    |                           |
                    +-------------+-------------+
                                  |
                         Amazon ECS Cluster
                            AWS Fargate
                                  |
                    +-------------+-------------+
                    |                           |
              Frontend Service             Backend Service
                    |                           |
              Port 8080                    Port 5000
                    |                           |
                    |                           |
              Private Subnets              Private Subnets
                                                |
                                                |
                                         Amazon RDS
                                          PostgreSQL
                                            Port 5432
                                                |
                                                |
                                        AWS Secrets Manager


                         AWS NETWORK INFRASTRUCTURE

                          Amazon VPC
                         10.16.0.0/16
                                |
                   +------------+------------+
                   |                         |
              Public Subnets            Private Subnets
                   |                         |
             Internet Gateway             NAT Gateway
                   |                         |
             Public Route Table        Private Route Table
                   |                         |
             Application ALB          ECS Fargate Tasks
                   |                         |
               NAT Gateway               RDS PostgreSQL
                   |
               Elastic IP
<<<<<<< HEAD




## AWS ECS Fargate Architecture

The following diagram illustrates the AWS infrastructure architecture and application deployment across two Availability Zones in Frankfurt (eu-central-1).

![AWS ECS Fargate Architecture](images/images/AWS ECS Fargate Architecture (1).png)
=======
>>>>>>> 5d2ce79384d117b49bf1ab99abeb5ce91a02af9f
