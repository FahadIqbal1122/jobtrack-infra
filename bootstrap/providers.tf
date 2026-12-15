provider "aws" {
  region = var.region

  default_tags {
    tags = {
      project   = "jobtrack"
      Env       = "shared"
      ManagedBy = "terraform"
    }
  }
}