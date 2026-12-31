module "network" {
  source = "../../modules/network"

  name     = "jobtrack-dev"
  vpc_cidr = "10.0.0.0/16"

  public_subnets   = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnets  = ["10.0.16.0/20", "10.0.32.0/20"]
  database_subnets = ["10.0.100.0/24", "10.0.101.0/24"]

  enable_nat_gateway = var.enable_nat_gateway
}

module "database" {
  source = "../../modules/database"

  name                 = "jobtrack-dev"
  vpc_id               = module.network.vpc_id
  db_subnet_group_name = module.network.database_subnet_group_name
  allowed_cidr_blocks  = [module.network.vpc_cidr_block]

  instance_class        = "db.t4g.micro"
  multi_az              = false
  backup_retention_days = 1
  deletion_protection   = false
  skip_final_snapshot   = true
}