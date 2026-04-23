variable "aws_region" {
  description = "AWS region for resource deployment"
  type        = string
}

variable "project_name" {
  description = "Project name used as resource name prefix"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where backend resources will be deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for ALB and ECS service"
  type        = list(string)
}

variable "container_image" {
  description = "Container image URI for the backend application"
  type        = string
}

variable "container_port" {
  description = "Port exposed by the container"
  type        = number
  default     = 5000
}

variable "desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
  default     = 1
}

variable "cpu" {
  description = "CPU units for ECS task"
  type        = string
  default     = "256"
}

variable "memory" {
  description = "Memory for ECS task in MiB"
  type        = string
  default     = "512"
}

variable "health_check_path" {
  description = "Health check path for ALB target group"
  type        = string
  default     = "/"
}

variable "alb_ingress_cidrs" {
  description = "Allowed CIDR blocks to access the ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "create_ecr" {
  description = "Whether to create an ECR repository"
  type        = bool
  default     = false
}