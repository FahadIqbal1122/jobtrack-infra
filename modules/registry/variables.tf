variable "project" {
  description = "Prefix for repository names (repos become <project>/<name>)"
  type        = string
}

variable "repositories" {
  description = "List of repository names to create"
  type        = list(string)
}

variable "keep_last" {
  description = "How many images to keep per repository (older ones are deleted)"
  type        = number
  default     = 20
}

variable "force_delete" {
  description = "Allow terraform destroy to delete repositories that still contain images"
  type        = bool
  default     = false
}