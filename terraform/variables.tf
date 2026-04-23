variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used as prefix for resources"
  type        = string
  default     = "dreamsquad"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "backend_container_image" {
  description = "Public container image URI for backend"
  type        = string
}

variable "backend_container_port" {
  description = "Port exposed by the backend container"
  type        = number
  default     = 5000
}

variable "backend_desired_count" {
  description = "Desired number of backend ECS tasks"
  type        = number
  default     = 1
}

variable "backend_cpu" {
  description = "CPU units for backend ECS task"
  type        = string
  default     = "256"
}

variable "backend_memory" {
  description = "Memory for backend ECS task"
  type        = string
  default     = "512"
}

variable "backend_health_check_path" {
  description = "ALB health check path for backend"
  type        = string
  default     = "/"
}

