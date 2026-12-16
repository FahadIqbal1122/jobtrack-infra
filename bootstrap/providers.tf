provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "jobtrack"
      Env       = "shared"
      ManagedBy = "terraform"
    }
  }
}