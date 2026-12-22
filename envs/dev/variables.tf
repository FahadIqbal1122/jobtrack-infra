variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "enable_nat_gateway" {
  description = "Turn the NAT gateway on only when needed (~$0.05/hour)"
  type        = bool
  default     = false
}