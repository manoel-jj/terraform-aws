output "frontend_url" {
  description = "Frontend public URL"
  value       = module.frontend.frontend_full_url
}

output "backend_url" {
  description = "Backend public URL"
  value       = module.backend.backend_url
}

output "backend_ecr_repository_url" {
  value = module.backend.ecr_repository_url
}