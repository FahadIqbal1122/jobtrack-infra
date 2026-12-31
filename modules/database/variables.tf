variable "name" {
  description = "Name prefix, e.g. jobtrack-dev"
  type        = string
}

variable "vpc_id" {
  description = "VPC to put the database security group in"
  type        = string
}

variable "db_subnet_group_name" {
  description = "DB subnet group (from the network module)"
  type        = string
}

variable "allowed_cidr_blocks" {
  description = "IP ranges allowed to connect on 5432 (tightened to EKS nodes in week 5)"
  type        = list(string)
}

variable "instance_class" {
  description = "RDS instance size"
  type        = string
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  description = "Disk size in GB"
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Standby copy in a second AZ (doubles cost — prod only)"
  type        = bool
  default     = false
}

variable "backup_retention_days" {
  description = "Days of automatic backups to keep (0 disables backups)"
  type        = number
  default     = 1
}

variable "deletion_protection" {
  description = "Block deletion of the database (turn ON for prod)"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip the final backup on destroy (true for throwaway dev)"
  type        = bool
  default     = true
}
