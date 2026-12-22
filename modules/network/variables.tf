variable "name" {
  description = "Name prefix for all network resources (e.g. jobtrack-dev)"
  type        = string
}

variable "vpc_cidr" {
  description = "IP range of the whole VPC"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid CIDR block, e.g. 10.0.0.0/16."
  }
}

variable "public_subnets" {
  description = "CIDRs for public subnets (one per AZ) - load balancers"
  type        = list(string)
}

variable "private_subnets" {
  description = "CIDRs for private subnets (one per AZ) - EKS nodes and pods"
  type        = list(string)
}

variable "database_subnets" {
  description = "CIDRs for isolated database subnets (one per AZ) - RDS"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Create a NAT gateway so private subnets can reach the internet"
  type        = bool
  default     = false

}
