variable "name_prefix" {
  description = "Prefix used in resource names"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "azs" {
  description = "Availability zones to use"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Create a NAT Gateway for the private app subntes"
  type        = bool
}
