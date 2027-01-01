output "repository_urls" {
  value = module.registry.repository_urls
}

output "registry_url" {
  value = module.registry.registry_url
}

output "github_role_arn" {
  description = "Role GitHub Actions assumes (put in the app repo as AWS_ROLE_ARN)"
  value       = aws_iam_role.github_ecr_push.arn
}

output "github_tf_plan_role_arn" {
  description = "Role for terraform plan on infra PRs (set as AWS_PLAN_ROLE_ARN in jobtrack-infra)"
  value       = aws_iam_role.github_tf_plan.arn
}