terraform {
  backend "s3" {
    bucket       = "jobtrack-tfstate-674123984762"
    key          = "envs/shared/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}