variable "project_name" {
  description = "Project name used as resource name prefix"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "backend_url" {
  description = "Public backend URL injected into frontend template"
  type        = string
}

