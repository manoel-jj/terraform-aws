output "backend_url" {
  description = "Backend public URL exposed by the Application Load Balancer"
  value       = "http://${aws_lb.alb.dns_name}"
}

output "backend_alb_dns_name" {
  description = "ALB DNS name for backend access"
  value       = aws_lb.alb.dns_name
}

output "ecr_repository_url" {
  description = "ECR repository URL, when created"
  value       = var.create_ecr ? aws_ecr_repository.repo[0].repository_url : null
}