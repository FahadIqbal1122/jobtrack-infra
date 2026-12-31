provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project   = "jobtrack"
      Env       = "shared"
      ManagedBy = "terraform"
    }
  }
}