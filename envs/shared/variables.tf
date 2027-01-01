variable "github_repo" {
  description = "GitHub repo allowed to push images, in immutable form OWNER@ID/REPO@ID"
  type        = string
  default     = "FahadIqbal1122@67923371/jobtrack-app@1519629084"
}

variable "infra_repo" {
  description = "Infra repo allowed to run terraform plan on PRs, in immutable form OWNER@ID/REPO@ID"
  type        = string
  default     = "FahadIqbal1122@67923371/jobtrack-infra@1519629213"
}