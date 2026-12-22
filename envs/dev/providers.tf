provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "jobtrack"
      Env       = "dev"
      ManagedBy = "terraform"
    }
  }
}
