terraform {
  backend "s3" {
    bucket       = "jobtrack-tfstate-674123984762"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}