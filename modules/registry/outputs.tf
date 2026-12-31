output "repository_urls" {
  value = { for name, repo in aws_ecr_repository.this : name => repo.repository_url }
}

output "registry_url" {
  description = "The registry host (used for docker login)"
  value       = split("/", aws_ecr_repository.this[var.repositories[0]].repository_url)[0]
}
