module "network" {
  source = "../../modules/network"

  name     = "jobtrack-dev"
  vpc_cidr = "10.0.0.0/16"

  public_subnets   = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnets  = ["10.0.16.0/20", "10.0.32.0/20"]
  database_subnets = ["10.0.100.0/24", "10.0.101.0/24"]

  enable_nat_gateway = var.enable_nat_gateway
}